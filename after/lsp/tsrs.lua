return {
	-- Neovim turns file watching off on Linux. Without it, errors go stale when files change
	-- outside the editor
	capabilities = {
		workspace = { didChangeWatchedFiles = { dynamicRegistration = true } },
	},
	settings = {
		typescript = {
			inlayHints = {
				parameterNames = { enabled = "all", suppressWhenArgumentMatchesName = false },
				parameterTypes = { enabled = true },
				variableTypes = { enabled = true, suppressWhenTypeMatchesName = false },
				propertyDeclarationTypes = { enabled = true },
				functionLikeReturnTypes = { enabled = true },
				enumMemberValues = { enabled = true },
			},
		},
	},
	-- Show the hints right away. <leader>uh still turns them off for one file
	on_attach = function(_, bufnr)
		vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
	end,
}
