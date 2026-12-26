require("config.global")
require("config.options") -- before the plugins, because they read options while loading
require("config.lazy")
require("config.keymaps")

vim.api.nvim_create_autocmd("FileType", {
	pattern = "php",
	callback = function()
		-- روشن کردن مجدد تو‌رفتگی پایه مخصوص فایل‌های PHP
		vim.opt_local.autoindent = true

		-- این گزینه هم برای محکم‌کاری است تا اگر موتور پیچیده Neovim
		-- خراب شد، حداقل تنظیمات پایه کار کند
		vim.opt_local.smartindent = true
	end,
})
