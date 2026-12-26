return {
	filetypes = { "php" },

	-- PHPantom takes only a few options from the editor. Everything else (diagnostics, PHPStan,
	-- formatting, ...) goes in .phpantom.toml in the project, or for all projects in
	-- ~/.config/phpantom_lsp/.phpantom.toml
	-- https://github.com/PHPantom-dev/phpantom_lsp/blob/main/docs/configuration.md
	init_options = {
		-- Needs PHPantom 1.0.0 or newer. Older versions ignore it and always send every hint
		inlayHints = {
			parameterNames = true,
			closureTypes = true,
		},
	},

	-- Show the hints right away. <leader>uh still turns them off for one file
	on_attach = function(_, bufnr)
		vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
	end,

	handlers = {
		-- Fix PHPantom incremental sync: also refresh the buffers that Neovim's handler skips.
		-- TODO: check if this is still needed after updating PHPantom, since _refresh is private
		["workspace/diagnostic/refresh"] = function(err, result, ctx)
			local response = vim.lsp.diagnostic.on_refresh(err, result, ctx)

			if not err then
				local client = vim.lsp.get_client_by_id(ctx.client_id)

				for bufnr in pairs(client and client.attached_buffers or {}) do
					if vim.api.nvim_buf_is_loaded(bufnr) then
						vim.lsp.diagnostic._refresh(bufnr, ctx.client_id)
					end
				end
			end

			return response
		end,
	},
}
