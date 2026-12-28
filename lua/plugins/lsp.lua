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
			"ty",
		},
		tools = {
			"mago",
			"stylua",
			"pint",
			"oxfmt",
			"php-cs-fixer",
			"ruff",
			"yq", -- Mason reads our own registry in mason/ with it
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

		local registry = require("mason-registry")

		local function install_missing()
			local installer = require("mason-tool-installer")
			installer.setup({ ensure_installed = opts.tools })
			-- run_on_start waits for VimEnter, which has already passed when this file loads
			installer.check_install(false)

			require("mason-lspconfig").setup({
				ensure_installed = opts.servers,
				-- Only our own list. Some formatters, like stylua, also have a language server
				automatic_enable = opts.servers,
			})
		end

		-- Refresh the registry before looking up any package, as the mason.nvim docs recommend
		registry.refresh(vim.schedule_wrap(function()
			if not registry.has_package("yq") or registry.is_installed("yq") then
				install_missing()
				return
			end

			-- New machine: without yq, Mason can't see the packages in mason/ yet. The yq from apt
			-- doesn't work, it's a different program with the same name.
			registry.get_package("yq"):install({}, function()
				registry.update(vim.schedule_wrap(install_missing))
			end)
		end))

		-- Show inlay hints in every file. <leader>uh turns them off and on everywhere
		vim.lsp.inlay_hint.enable(true)

		-- The settings of each server are in after/lsp/<server>.lua
		vim.lsp.enable(opts.servers)
	end,
}
