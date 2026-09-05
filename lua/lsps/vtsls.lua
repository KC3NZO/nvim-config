-- ================================================================================
-- NOTE: inlayHints commented due to performance issues
-- ================================================================================

return {
	enabled = false,
	filetypes = {
		"javascript",
		"javascriptreact",
		"javascript.jsx",
		"typescript",
		"typescriptreact",
		"typescript.tsx",
	},
	-- trace = "verbose",
	settings = {
		-- vtsls = {
		-- tsserver = { maxTsServerMemory = 4096 },
		-- experimental = {
		-- 	completion = {
		-- 		enableServerSideFuzzyMatch = true,
		-- 		entriesLimit = 50,
		-- 	},
		-- },
		-- },
		typescript = {
			tsserver = { useSyntaxServer = true },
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
