return {
	settings = {
		Lua = {
			workspace = {
				checkThirdParty = false,
			},
			completion = {
				callSnippet = "Replace",
			},
			-- Only parameter names. Hints stay hidden until they are toggled with <leader>uh
			hint = {
				enable = true,
				paramName = "All",
				paramType = false,
				setType = false,
				arrayIndex = "Disable",
				await = false,
				semicolon = "Disable",
			},
		},
	},
}
