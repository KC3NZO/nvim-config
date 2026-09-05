-- ================================================================================
-- NOTE: inlayHints commented due to performance issues
-- ================================================================================
return {
	filetypes = {
		"javascript",
		"javascriptreact",
		"javascript.jsx",
		"typescript",
		"typescriptreact",
		"typescript.tsx",
	},
	cmd_env = {
		NODE_OPTIONS = "--max-old-space-size=768",
		GOMEMLIMIT = "768MiB",
	},
	-- trace = "verbose",
	settings = {

		typescript = {
			tsserver = { useSyntaxServer = true, maxTsServerMemory = 768 },
			preferences = { includePackageJsonAutoImports = "off" },
			inlayHints = {
				parameterNames = {
					enabled = "none", -- 🎯 نمایش اسم پارامترها (این همونیه که می‌خوای روشن باشه)
					suppressWhenArgumentMatchesName = true,
				},
				variableTypes = { enabled = false }, -- 🎯 خاموش کردن تایپ متغیرها (همون قطاری که جلوی const اومده بود)
				parameterTypes = { enabled = false },
				propertyDeclarationTypes = { enabled = false },
				functionLikeReturnTypes = { enabled = false },
				enumMemberValues = { enabled = false },
			},
		},
		javascript = {
			tsserver = { maxTsServerMemory = 768 },
			inlayHints = {
				parameterNames = {
					enabled = "none",
					suppressWhenArgumentMatchesName = true,
				},
				variableTypes = { enabled = false },
				parameterTypes = { enabled = false },
				propertyDeclarationTypes = { enabled = false },
				functionLikeReturnTypes = { enabled = false },
				enumMemberValues = { enabled = false },
			},
		},
	},
}
