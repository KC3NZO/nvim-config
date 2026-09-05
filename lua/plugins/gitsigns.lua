return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		signs = {
			add = { text = "▎" },
			change = { text = "▎" },
			delete = { text = "▼" },
			topdelete = { text = "▲" },
			changedelete = { text = "▎" },
			untracked = { text = "▎" },
		},
		signs_staged = {
			add = { text = "▎" },
			change = { text = "▎" },
			delete = { text = "▼" },
			topdelete = { text = "▲" },
			changedelete = { text = "▎" },
		},
		signcolumn = true,
		numhl = false,
		linehl = false,
		word_diff = false,
		current_line_blame = true,
		current_line_blame_opts = { delay = 300 },
	},
	config = function()
		-- رنگ‌بندی دستی، هرکدوم یه رنگ جدا از پالت tokyonight-night
		vim.api.nvim_set_hl(0, "GitSignsAdd", { fg = "#9ece6a" }) -- سبز
		vim.api.nvim_set_hl(0, "GitSignsChange", { fg = "#e0af68" }) -- زرد/نارنجی
		vim.api.nvim_set_hl(0, "GitSignsDelete", { fg = "#f7768e" }) -- قرمز
		vim.api.nvim_set_hl(0, "GitSignsChangedelete", { fg = "#bb9af7" }) -- بنفش
		vim.api.nvim_set_hl(0, "GitSignsUntracked", { fg = "#7dcfff" }) -- آبی
	end,
}
