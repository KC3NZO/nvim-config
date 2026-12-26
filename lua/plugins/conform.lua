-- PHP projects choose their own formatter. The first match wins, and Mago is the fallback.
local php_formatters = {
	{ name = "mago_format", config = { "mago.toml" } },
	{ name = "pint", config = { "pint.json" }, binary = "vendor/bin/pint" },
	{ name = "php_cs_fixer", config = { ".php-cs-fixer.php", ".php-cs-fixer.dist.php" } },
}

local function php_formatter(bufnr)
	local composer_root = vim.fs.root(bufnr, "composer.json")

	for _, formatter in ipairs(php_formatters) do
		local has_config = vim.fs.root(bufnr, formatter.config)
		local has_binary = composer_root
			and formatter.binary
			and vim.uv.fs_stat(vim.fs.joinpath(composer_root, formatter.binary))

		if has_config or has_binary then
			return { formatter.name }
		end
	end

	return { "mago_format" }
end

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
			php = php_formatter,
			javascript = { "oxfmt" },
			javascriptreact = { "oxfmt" },
			typescript = { "oxfmt" },
			typescriptreact = { "oxfmt" },
			css = { "oxfmt" },
			scss = { "oxfmt" },
			less = { "oxfmt" },
			python = { "ruff_format" },
		},
		formatters = {
			-- Both read their config from the working directory
			mago_format = {
				cwd = function(_, ctx)
					return vim.fs.root(ctx.dirname, "mago.toml")
				end,
			},
			pint = {
				cwd = function(_, ctx)
					return vim.fs.root(ctx.dirname, "pint.json") or vim.fs.root(ctx.dirname, "composer.json")
				end,
			},
			-- Use our own config when the project doesn't have one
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
