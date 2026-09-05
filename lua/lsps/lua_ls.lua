return {
	settings = {
		Lua = {
			-- diagnostics = { globals = { "vim" } },
			workspace = {
				checkThirdPart = true,
			},
			completion = {
				callSnippet = "Replace",
			},
			inlayHints = {
				-- 🎯 فقط اسم پارامترها روشن باشه
				parameterNames = { enabled = true },

				-- 🎯 مخفی کردن بقیه تایپ‌های شلوغ‌کننده
				parameterTypes = { enabled = false },
				variableTypes = { enabled = false },
				propertyDeclarationTypes = { enabled = false },
				functionLikeReturnTypes = { enabled = false },
			},
		},
	},
}
