-- Shows an animated ronin, drawn with braille characters, to the left of the dashboard menu.
-- ronin.json holds the drawing: `rows` lists every different line as { text, colors }, where
-- each letter of `colors` picks a color from `palette`, and `frames` lists row numbers.

local M = {}

local GAP = 6 -- empty columns between the ronin and the menu

local ns = vim.api.nvim_create_namespace("dashboard_ronin")

local art ---@type { width: integer, height: integer, fps: integer, palette: string[], rows: string[][], frames: integer[][] }?
local view ---@type { win: integer, buf: integer, timer: uv.uv_timer_t, drawn: integer[] }?
local focused = true

local function load_art()
	if not art then
		local path = vim.fn.stdpath("config") .. "/lua/customizations/snacks/dashboard/ronin.json"
		art = vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
	end
	return art
end

local function set_highlights()
	for i, color in ipairs(load_art().palette) do
		vim.api.nvim_set_hl(0, "DashboardRonin" .. i, { fg = color })
	end
end

---@param line integer 0-based
---@param row string[]
local function draw_row(buf, line, row)
	local text, colors = row[1], row[2]
	vim.api.nvim_buf_set_lines(buf, line, line + 1, false, { text })
	vim.api.nvim_buf_clear_namespace(buf, ns, line, line + 1)

	-- One highlight for every stretch of the same color
	local start = 1
	while start <= #colors do
		local color = colors:byte(start)
		local stop = start
		while colors:byte(stop + 1) == color do
			stop = stop + 1
		end
		vim.api.nvim_buf_set_extmark(buf, ns, line, vim.str_byteindex(text, "utf-32", start - 1), {
			end_col = vim.str_byteindex(text, "utf-32", stop),
			hl_group = "DashboardRonin" .. (color - 96), -- "a" is byte 97, so it means color 1
		})
		start = stop + 1
	end
end

---@param frame integer[]
local function draw(frame)
	for i, row in ipairs(frame) do
		if view.drawn[i] ~= row then
			draw_row(view.buf, i - 1, load_art().rows[row])
			view.drawn[i] = row
		end
	end
end

local function hide()
	if not view then
		return
	end
	view.timer:close()
	if vim.api.nvim_win_is_valid(view.win) then
		vim.api.nvim_win_close(view.win, true)
	end
	view = nil
end

---@param win integer the dashboard window
---@param row integer
---@param col integer
local function show(win, row, col)
	hide()
	set_highlights()

	local frames = load_art().frames
	local buf = vim.api.nvim_create_buf(false, true)
	vim.bo[buf].bufhidden = "wipe"
	vim.bo[buf].undolevels = -1
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.fn["repeat"]({ "" }, art.height))

	view = {
		buf = buf,
		win = vim.api.nvim_open_win(buf, false, {
			relative = "win",
			win = win,
			row = row,
			col = col,
			width = art.width,
			height = art.height,
			style = "minimal",
			border = "none",
			focusable = false,
			noautocmd = true,
			zindex = 11, -- right above the dashboard, below everything else
		}),
		timer = assert(vim.uv.new_timer()),
		drawn = {},
	}
	vim.wo[view.win].winhighlight = "Normal:SnacksDashboardNormal,NormalFloat:SnacksDashboardNormal"
	draw(frames[1])

	local index = 1
	local this = view
	local interval = math.floor(1000 / art.fps)
	view.timer:start(
		interval,
		interval,
		vim.schedule_wrap(function()
			if view ~= this or not focused then
				return
			elseif not vim.api.nvim_win_is_valid(view.win) then
				hide()
				return
			end
			index = index % #frames + 1
			draw(frames[index])
		end)
	)
end

local function create_autocmds()
	local group = vim.api.nvim_create_augroup("dashboard_ronin", { clear = true })
	vim.api.nvim_create_autocmd("User", { group = group, pattern = "SnacksDashboardClosed", callback = hide })
	vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_highlights })
	vim.api.nvim_create_autocmd({ "FocusGained", "FocusLost" }, {
		group = group,
		callback = function(event)
			focused = event.event == "FocusGained"
		end,
	})
end

-- A dashboard section without items of its own. Snacks runs it again on every resize, so it
-- places the ronin and moves the menu next to him, or leaves the menu alone in the center
-- when there is not enough room for both.
function M.section(dashboard)
	create_autocmds()

	local size, menu_width = dashboard:size(), dashboard.opts.width
	local width = load_art().width + GAP + menu_width
	if size.width < width + 2 or size.height < art.height then
		dashboard.opts.col = nil
		hide()
		return
	end

	local left = math.floor((size.width - width) / 2)
	dashboard.opts.col = left + art.width + GAP
	show(dashboard.win, math.floor((size.height - art.height) / 2), left)
end

return M
