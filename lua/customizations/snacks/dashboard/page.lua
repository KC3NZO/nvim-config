-- Makes the dashboard behave like a page instead of a text buffer: it can't be scrolled or
-- selected, the cursor and the statusline are hidden, and it comes back when the last buffer
-- is closed.

local M = {}

local BLOCKED_KEYS = {
	-- Scrolling
	"<ScrollWheelUp>", "<ScrollWheelDown>", "<ScrollWheelLeft>", "<ScrollWheelRight>",
	"<S-ScrollWheelUp>", "<S-ScrollWheelDown>", "<C-ScrollWheelUp>", "<C-ScrollWheelDown>",
	"<C-e>", "<C-y>", "<C-d>", "<C-u>", "<C-f>", "<C-b>", "<PageUp>", "<PageDown>",
	-- Selecting
	"v", "V", "<C-v>", "<C-q>", "<LeftMouse>", "<LeftDrag>", "<LeftRelease>", "<RightMouse>", "<MiddleMouse>",
	"<2-LeftMouse>", "<3-LeftMouse>", "<4-LeftMouse>", "<S-LeftMouse>", "<C-LeftMouse>", "<M-LeftMouse>",
	-- Runs the item under the cursor, which can't be seen
	"<CR>",
}

local function is_dashboard(buf)
	return vim.bo[buf].filetype == "snacks_dashboard"
end

local function block_keys()
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		local buf = vim.api.nvim_win_get_buf(win)
		if is_dashboard(buf) then
			vim.b[buf].snacks_scroll = false
			for _, key in ipairs(BLOCKED_KEYS) do
				vim.keymap.set("n", key, "<Nop>", { buffer = buf, nowait = true })
			end
		end
	end
end

-- Catches every other way to scroll, such as the mouse wheel while a picker is focused
local function undo_scroll(event)
	local win = tonumber(event.match)
	if not win or not vim.api.nvim_win_is_valid(win) then
		return
	end
	local buf = vim.api.nvim_win_get_buf(win)
	if not is_dashboard(buf) or vim.api.nvim_buf_line_count(buf) > vim.api.nvim_win_get_height(win) then
		return
	end
	vim.api.nvim_win_call(win, function()
		local view = vim.fn.winsaveview()
		if view.topline ~= 1 or view.leftcol ~= 0 then
			vim.fn.winrestview({ topline = 1, leftcol = 0 })
		end
	end)
end

-- 'guicursor' always points to this group and only the group changes, because noice.nvim
-- saves and restores the option itself
local function update_cursor()
	local hidden = is_dashboard(vim.api.nvim_get_current_buf())
	vim.api.nvim_set_hl(0, "DashboardCursor", hidden and { blend = 100, nocombine = true } or { reverse = true })
end

local function normal_windows()
	return vim.tbl_filter(function(win)
		return vim.api.nvim_win_get_config(win).relative == ""
	end, vim.api.nvim_tabpage_list_wins(0))
end

local hidden_laststatus ---@type integer? the value to go back to

local function set_statusline_hidden(hidden)
	if hidden and vim.o.laststatus ~= 0 then
		hidden_laststatus = vim.o.laststatus
		vim.o.laststatus = 0
	elseif not hidden and hidden_laststatus then
		if vim.o.laststatus == 0 then
			vim.o.laststatus = hidden_laststatus
		end
		hidden_laststatus = nil
	end
end

-- Snacks hides the statusline only for the dashboard at startup, and lualine can show it again
local function update_statusline()
	local wins = normal_windows()
	set_statusline_hidden(#wins == 1 and is_dashboard(vim.api.nvim_win_get_buf(wins[1])))
end

local function is_empty(buf)
	return vim.api.nvim_buf_get_name(buf) == ""
		and vim.bo[buf].buftype == ""
		and not vim.bo[buf].modified
		and vim.api.nvim_buf_line_count(buf) == 1
		and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
end

-- Neovim shows an empty buffer after the last one is closed. Put the dashboard there instead.
local function replace_empty_buffer()
	local wins = normal_windows()
	if #wins ~= 1 then
		return
	end

	local win = wins[1]
	local buf = vim.api.nvim_win_get_buf(win)
	local typing = win == vim.api.nvim_get_current_win() and vim.fn.mode() ~= "n"
	local others = vim.tbl_filter(function(info)
		return info.bufnr ~= buf
	end, vim.fn.getbufinfo({ buflisted = 1 }))
	if is_empty(buf) and #others == 0 and not typing then
		set_statusline_hidden(true) -- before opening, so the page is centered in the full height
		Snacks.dashboard.open({ buf = buf, win = win })
	end
end

function M.setup()
	vim.opt.guicursor:append("n:DashboardCursor")

	local group = vim.api.nvim_create_augroup("dashboard_page", { clear = true })
	vim.api.nvim_create_autocmd("User", {
		group = group,
		pattern = "SnacksDashboardUpdatePost",
		callback = function()
			block_keys()
			update_cursor()
			vim.schedule(update_statusline)
		end,
	})
	vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter", "ColorScheme" }, {
		group = group,
		callback = vim.schedule_wrap(update_cursor),
	})
	vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter", "TabEnter", "VimEnter" }, {
		group = group,
		callback = vim.schedule_wrap(update_statusline),
	})
	vim.api.nvim_create_autocmd("OptionSet", {
		group = group,
		pattern = "laststatus",
		callback = vim.schedule_wrap(update_statusline),
	})
	vim.api.nvim_create_autocmd("WinScrolled", { group = group, callback = undo_scroll })
	vim.api.nvim_create_autocmd("BufDelete", { group = group, callback = vim.schedule_wrap(replace_empty_buffer) })
	-- Closing a split can leave only an empty buffer behind. Floats don't count, so closing a
	-- picker over a new file keeps that file.
	vim.api.nvim_create_autocmd("WinClosed", {
		group = group,
		callback = function(event)
			local win = tonumber(event.match)
			if win and vim.api.nvim_win_is_valid(win) and vim.api.nvim_win_get_config(win).relative == "" then
				vim.schedule(replace_empty_buffer)
			end
		end,
	})
end

return M
