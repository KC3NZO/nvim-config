return {
	"romus204/tree-sitter-manager.nvim",
	-- build = ":TSUpdate",
	-- enabled = false, -- (نکته بالا رو حتماً بخون)
	-- main = "tree-sitter-manager",
	-- opts = {
	-- 	auto_install = true,
	-- },
	build = ":TSUpdate",
	config = function()
		require("tree-sitter-manager").setup({
			auto_install = true,
			highlight = true,
		})
	end,
}
-- return {
-- 	"nvim-treesitter/nvim-treesitter",
-- 	branch = "main",
-- 	build = ":TSUpdate",
-- 	endabled = false,
-- 	-- اینجا s آخر configs خیلی مهمه
-- 	main = "nvim-treesitter.config",
-- 	opts = {
-- 		ensure_installed = {
-- 			"html",
-- 			"javascript",
-- 			"typescript",
-- 			"php",
-- 			"tsx",
-- 			"jsx",
-- 			"svelte",
-- 			"vue",
-- 			"xml",
-- 			"svg",
-- 			"css",
-- 		},
-- 		auto_install = true,
-- 		highlight = {
-- 			enable = true, -- این سینتکس را به صورت خودکار روشن می‌کند
-- 			additional_vim_regex_highlighting = false,
-- 		},
-- 		indent = {
-- 			enable = true,
-- 		},
-- 	},
-- }
