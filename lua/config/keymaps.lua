-- Saving
vim.keymap.set({ "n", "i", "o" }, "<C-s>", function()
	if vim.api.nvim_buf_get_name(0) ~= "" then
		vim.cmd("w")
		return
	end

	-- No name yet: open the command line with ":w " so the name can be typed
	local mode = vim.api.nvim_get_mode().mode
	local prefix = ""
	if mode:sub(1, 1) == "i" then
		prefix = "<C-\\><C-o>"
	elseif mode:sub(1, 2) == "no" then
		prefix = "<Esc>"
	end
	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(prefix .. ":w ", true, false, true), "n", false)
end, {
	noremap = true,
	desc = "Save buffer",
})

-- Deleting in insert mode
vim.keymap.set("i", "<C-d>", "<Del>", { noremap = true, silent = true, desc = "Alias of Delete" })
vim.keymap.set("i", "<C-S-d>", "<C-\\><C-o>de", { noremap = true, silent = true, desc = "Delete word forward " })

-- Moving the current line
vim.keymap.set("n", "<C-j>", ":m .+1<CR>==", { silent = true, desc = "Move the line down" })
vim.keymap.set("n", "<C-k>", ":m .-2<CR>==", { silent = true, desc = "Move the line up" })

-- Moving the selected lines
vim.keymap.set("v", "<C-k>", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move the selected lines up" })
vim.keymap.set("v", "<C-j>", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move the selected lines down" })

-- System clipboard
vim.keymap.set({ "n", "v" }, "<leader>Y", '"+y', { desc = "Yank to clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>P", '"+p', { desc = "Paste from clipboard" })
