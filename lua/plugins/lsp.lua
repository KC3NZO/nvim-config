return {
	"neovim/nvim-lspconfig",
	event = "VeryLazy",
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		"saghen/blink.cmp",
		-- "hrsh7th/cmp-nvim-lsp",
	},
	opts = {
		servers = {
			-- "intelephense",
			"phpantom_lsp",
			"lua_ls",
			-- "tsgo",
			"vtsls",
			"html",
			"cssls",
			"dockerls",
			"jsonls",
			"pyright",
			-- "tailwindcss",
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

		vim.api.nvim_create_autocmd("VimLeavePre", {
			callback = function()
				for _, client in ipairs(vim.lsp.get_clients()) do
					client:stop(true)
				end
			end,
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
				-- automatic_enable = false,
			})
		end)

		-- local capabilities = require("cmp_nvim_lsp").default_capabilities()

		local capabilities = require("blink.cmp").get_lsp_capabilities()

		for _, server_name in ipairs(opts.servers) do
			local require_ok, custom_opts = pcall(require, "lsps." .. server_name)
			custom_opts = require_ok and custom_opts or {}

			-- Fix PHPantom incremental sync
			if server_name == "phpantom_lsp" then
				custom_opts.handlers = vim.tbl_deep_extend("force", custom_opts.handlers or {}, {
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
				})
			end

			if custom_opts.enabled ~= false then
				custom_opts.capabilities = vim.tbl_deep_extend("force", capabilities, custom_opts.capabilities or {})

				vim.lsp.config(server_name, custom_opts)
				vim.lsp.enable(server_name)
			end
		end

		-- vim.lsp.inlay_hint.enable(true)
	end,
}
