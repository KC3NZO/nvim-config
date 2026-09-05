return {
	{
		"folke/lazydev.nvim",
		ft = "lua", -- فقط زمانی لود می‌شود که یک فایل Lua باز کنید
		opts = {
			library = {
				-- برای پشتیبانی از تایپ‌های جدید vim.uv (نسخه جدید vim.loop)
				{ path = "${3rd}/luvit-meta/library", words = { "vim%.uv" } },
				{ path = "snacks.nvim", words = { "Snacks" } },
			},
		},
	},
	{ "Bilal2453/luvit-meta", lazy = true }, -- پیش‌نیاز اختیاری برای vim.uv
}
