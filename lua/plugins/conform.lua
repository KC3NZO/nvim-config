return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>F",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = "",
			desc = "Format buffer",
		},
	},
	---@type conform.setupOpts
	opts = {
		log_level = vim.log.levels.DEBUG,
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
		format_after_save = function(bufnr)
			vim.b[bufnr].conform_formatting = true
			return { lsp_format = "fallback" }
		end,
	},
	init = function()
		vim.api.nvim_create_autocmd("User", {
			pattern = "ConformFormatPost",
			callback = function(args)
				vim.b[args.buf].conform_formatting = false
			end,
		})
	end,
}
