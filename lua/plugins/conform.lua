return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>F",
			function()
				local bufnr = vim.api.nvim_get_current_buf()
				vim.b[bufnr].conform_formatting = true -- shown in the statusline
				require("conform").format({ bufnr = bufnr, async = true, lsp_format = "fallback" }, function()
					if vim.api.nvim_buf_is_valid(bufnr) then
						vim.b[bufnr].conform_formatting = false
					end
				end)
			end,
			mode = "",
			desc = "Format buffer",
		},
	},
	---@type conform.setupOpts
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			php = { "mago_format" },
			javascript = { "oxfmt" },
			javascriptreact = { "oxfmt" },
			typescript = { "oxfmt" },
			typescriptreact = { "oxfmt" },
			css = { "oxfmt" },
			scss = { "oxfmt" },
			less = { "oxfmt" },
		},
		formatters = {
			oxfmt = {
				prepend_args = function(_, ctx)
					local has_local =
						vim.fs.find({ ".oxfmtrc.json", ".oxfmtrc.jsonc", "oxfmt.config.ts", "oxfmt.config.mts" }, {
							upward = true,
							path = ctx.dirname,
							type = "file",
						})[1]

					if has_local then
						return {}
					end

					return { "-c", vim.fn.stdpath("config") .. "/formatters/oxfmtrc.json" }
				end,
			},
		},
		format_on_save = function()
			return { timeout_ms = 10000, lsp_format = "fallback" }
		end,
	},
}
