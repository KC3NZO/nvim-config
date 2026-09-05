-- Save File
vim.keymap.set({ "n", "i", "o" }, "<C-s>", function()
	local buf_name = vim.api.nvim_buf_get_name(0)

	if buf_name == "" then
		vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-\\><C-o>:w ", true, false, true), "n", false)
	else
		vim.cmd("w")
	end
end, {
	noremap = true,
	desc = "Save buffer",
})

-- Deleting block
vim.keymap.set("i", "<C-d>", "<Del>", { noremap = true, silent = true, desc = "Alias of Delete" })
vim.keymap.set("i", "<C-S-d>", "<C-\\><C-o>de", { noremap = true, silent = true, desc = "Delete word forward " })

-- Movine line normal mode
vim.keymap.set("n", "<C-j>", ":m .+1<CR>==", { silent = true, desc = "Move the cursor to one line down" })
vim.keymap.set("n", "<C-k>", ":m .-2<CR>==", { silent = true, desc = "Move the cursor to one line above" })

-- Movine selected lines
vim.keymap.set("v", "<C-k>", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move the selected lines one line down" })
vim.keymap.set("v", "<C-j>", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move the selected lines one line up" })

-- Global pasing and yanking
vim.keymap.set({ "n", "v" }, "<leader>Y", '"+y', { desc = "Yank to clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>P", '"+p', { desc = "Paste from clipboard" })
