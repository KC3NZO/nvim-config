require("config.global")
require("config.options") -- before the plugins, because they read options while loading
require("config.lazy")
require("config.keymaps")

vim.api.nvim_create_autocmd("FileType", {
	pattern = "php",
	callback = function()
		-- Turn the basic indentation back on for PHP files
		vim.opt_local.autoindent = true

		-- A safety net: basic indentation still works if Neovim's own PHP indent fails
		vim.opt_local.smartindent = true
	end,
})
