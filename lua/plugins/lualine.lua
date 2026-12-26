local bufonly = function()
	return vim.bo.buftype == ""
end

local function show_formatter()
	local formatters = require("conform").list_formatters(0)

	if #formatters == 0 then
		return "󰉼 No Formatter"
	end

	local names = {}

	for _, formatter in ipairs(formatters) do
		table.insert(names, formatter.name)
	end

	local label = table.concat(names, ", ")

	if vim.b.conform_formatting then
		return "󰑮 " .. label
	end

	return "󰉼 " .. label
end

-- Shows the names of the language servers, plus a spinner and the percentage (if the server
-- sends one) while they work. Formatters are left out, because show_formatter lists them.
local lsp_progress = {
	spinner_frames = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" },
	work_by_client = {},
	percent_by_client = {},
}

vim.api.nvim_create_autocmd("LspProgress", {
	group = vim.api.nvim_create_augroup("lualine_lsp_progress_percentage", { clear = true }),
	callback = function(event)
		local value = event.data.params.value
		local client_id = event.data.client_id

		local work = lsp_progress.work_by_client[client_id] or 0
		local delta = value.kind == "begin" and 1 or (value.kind == "end" and -1 or 0)
		lsp_progress.work_by_client[client_id] = math.max(work + delta, 0)

		if value.kind == "end" then
			lsp_progress.percent_by_client[client_id] = nil
		elseif value.percentage then
			lsp_progress.percent_by_client[client_id] = value.percentage
		end

		pcall(function()
			require("lualine").refresh()
		end)
	end,
})

local function show_lsp_progress()
	local formatter_names = {}
	local ok, formatters = pcall(function()
		return require("conform").list_formatters(0)
	end)
	if ok then
		for _, f in ipairs(formatters) do
			formatter_names[f.name] = true
		end
	end

	local get_clients = vim.lsp.get_clients or vim.lsp.get_active_clients
	local clients = get_clients({ bufnr = 0 })

	local names = {}
	local any_active = false
	local percent = nil

	for _, client in ipairs(clients) do
		if not formatter_names[client.name] then
			table.insert(names, client.name)

			local work = lsp_progress.work_by_client[client.id] or 0
			if work > 0 then
				any_active = true
				if not percent then
					percent = lsp_progress.percent_by_client[client.id]
				end
			end
		end
	end

	if #names == 0 then
		return ""
	end

	local label = table.concat(names, ", ")

	if not any_active then
		return " " .. label
	end

	local hrtime = (vim.uv or vim.loop).hrtime
	local frames = lsp_progress.spinner_frames
	-- The next frame every 80 ms
	local spinner = frames[math.floor(hrtime() / (1e6 * 80)) % #frames + 1]

	if percent then
		-- %%%% becomes %% here, which the statusline shows as a single %
		return string.format(" %s %s %d%%%%", label, spinner, percent)
	end

	return " " .. label .. " " .. spinner
end

return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		options = {
			globalstatus = true,
			refresh = { statusline = 50 }, -- often enough for the spinner
		},
		sections = {
			lualine_a = { "mode" },
			lualine_b = { "branch", "diff", "diagnostics" },
			lualine_c = { { "filename", cond = bufonly } },
			lualine_x = {
				{
					"%S", -- the keys typed so far, see 'showcmdloc'
					color = { fg = "#ff9e64", gui = "bold" },
				},
				{
					"encoding",
					cond = function()
						local enc = vim.bo.fileencoding
						return enc ~= "" and enc ~= "utf-8" and enc ~= "utf8"
					end,
				},
				{
					show_formatter,
					cond = bufonly,
					color = { fg = "#9ece6a" },
				},
				{
					show_lsp_progress,
					cond = bufonly,
					color = { fg = "#7aa2f7", gui = "bold" },
				},
				{
					"filetype",
					cond = bufonly,
				},
			},
			lualine_y = { { "progress", cond = bufonly } },
			lualine_z = { { "location", cond = bufonly } },
		},
	},
}
