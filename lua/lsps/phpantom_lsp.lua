return {
	filetypes = { "php" },
	root_markers = { ".phpantom.toml", ".git", "composer.json" },
	cmd = {
		vim.fn.stdpath("data") .. "/mason/bin/phpantom_lsp",
		"--stdio",
	},
	-- TODO: Check for updates of phpantom_lsp
	-- on_init = function(client)
	-- 	client.server_capabilities.inlayHintProvider = false
	-- end,
	settings = {
		phpantom_lsp = {
			inlayHints = {
				-- 🎯 همه رو false می‌کنیم تا رم سیستم الکی درگیر نشه
				parameterNames = { enabled = "none" },
				parameterTypes = { enabled = false },
				variableTypes = { enabled = false },
				propertyDeclarationTypes = { enabled = false },
				functionLikeReturnTypes = { enabled = false },
			},
		},
	},
}
