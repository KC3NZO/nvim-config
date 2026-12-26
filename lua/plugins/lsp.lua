return {
	"neovim/nvim-lspconfig",
	event = "VeryLazy",
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		"saghen/blink.cmp",
	},
	opts = {
		servers = {
			"phpantom_lsp",
			"lua_ls",
			"tsrs",
			"html",
			"cssls",
			"dockerls",
			"jsonls",
			"pyright",
		},
		tools = {
			"mago",
			"stylua",
			"pint",
			"oxfmt",
			"phpstan",
			"php-cs-fixer",
		},
	},
	config = function(_, opts)
		vim.diagnostic.config({
			virtual_text = true,
			virtual_lines = false,
			signs = true,
			update_in_insert = false,
			underline = true,
		})

		require("mason").setup({
			ui = { border = "none" },
			max_concurrent_installers = 1,
			registries = {
				"file:" .. vim.fn.stdpath("config") .. "/mason",
				"github:mason-org/mason-registry",
			},
		})

		-- قبل از resolve کردن هر اسمی، مطمئن می‌شیم registry تازه‌ست.
		-- این دقیقاً همون چیزیه که خود مستندات mason.nvim توصیه می‌کنه.
		require("mason-registry").refresh(function()
			require("mason-tool-installer").setup({
				ensure_installed = opts.tools,
				run_on_start = true,
			})

			require("mason-lspconfig").setup({
				ensure_installed = opts.servers,
				-- Only our own list. Some formatters, like stylua, also have a language server
				automatic_enable = opts.servers,
			})
		end)

		-- The settings of each server are in after/lsp/<server>.lua
		vim.lsp.enable(opts.servers)
	end,
}
