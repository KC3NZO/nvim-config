return {
	enabled = false,
	settings = {
		intelephense = {
			inlayHints = {
				-- 🎯 فقط اسم پارامترها روشن باشه
				parameterNames = { enabled = "none" },

				-- 🎯 مخفی کردن بقیه تایپ‌های شلوغ‌کننده
				parameterTypes = { enabled = false },
				variableTypes = { enabled = false },
				propertyDeclarationTypes = { enabled = false },
				functionLikeReturnTypes = { enabled = false },
			},
		},
	},
}
