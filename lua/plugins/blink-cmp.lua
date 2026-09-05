-- lua/plugins/blink-cmp.lua
-- return {
-- 	"saghen/blink.cmp",
-- 	event = "InsertEnter",
-- 	version = "1.*", -- باینری Rust از قبل کامپایل‌شده دانلود می‌شه، نیازی به cargo نیست
-- 	dependencies = {
-- 		"rafamadriz/friendly-snippets",
-- 		"L3MON4D3/LuaSnip",
-- 	},
-- 	opts = {
-- 		keymap = {
-- 			preset = "none", -- خودمون دستی می‌چینیم، عین چیزی که داشتی
-- 			["<C-k>"] = { "select_prev", "fallback" },
-- 			["<C-j>"] = { "select_next", "fallback" },
-- 			["<C-b>"] = { "scroll_documentation_up", "fallback" },
-- 			["<C-f>"] = { "scroll_documentation_down", "fallback" },
-- 			["<C-space>"] = { "show", "fallback" },
-- 			["<C-e>"] = { "hide", "fallback" },
-- 			["<CR>"] = { "accept", "fallback" },
-- 			["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
-- 			["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
-- 		},
-- 		snippets = { preset = "luasnip" },
-- 		completion = {
-- 			list = { max_items = 50 },
-- 			menu = {
-- 				border = "none",
-- 				draw = {
-- 					columns = { { "kind_icon" }, { "label", "label_description", gap = 1 } },
-- 				},
-- 			},
-- 			documentation = {
-- 				auto_show = true,
-- 				window = {
-- 					border = "none",
-- 				},
-- 			},
-- 		},
-- 		sources = {
-- 			default = { "lsp", "snippets", "buffer", "path" },
-- 		},
-- 	},
-- 	config = function(_, opts)
-- 		require("luasnip.loaders.from_vscode").lazy_load()
-- 		require("blink.cmp").setup(opts)
-- 	end,
-- }
return {
	"saghen/blink.cmp",
	event = "InsertEnter",
	version = "1.*",
	dependencies = {
		"rafamadriz/friendly-snippets",
		"L3MON4D3/LuaSnip",
	},
	opts = {
		enabled = function()
			return vim.g.blink_cmp_enabled ~= false
		end,
		keymap = {
			preset = "none",
			["<C-k>"] = { "select_prev", "fallback" },
			["<C-j>"] = { "select_next", "fallback" },
			["<C-b>"] = { "scroll_documentation_up", "fallback" },
			["<C-f>"] = { "scroll_documentation_down", "fallback" },
			["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
			["<C-e>"] = { "hide", "fallback" },
			["<CR>"] = { "accept", "fallback" },
			["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
			["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
		},
		snippets = {
			preset = "luasnip",
		},
		completion = {
			menu = {
				auto_show = true,
				border = "none",
				draw = {
					columns = { { "kind_icon" }, { "label", "label_description", gap = 1 } },
				},
			},
			trigger = {
				show_on_keyword = true,
				show_on_trigger_character = true,
				show_on_insert_on_trigger_character = true,
				show_on_accept_on_trigger_character = true,
				show_in_snippet = true,
			},
			accept = {
				auto_brackets = { enabled = true },
			},
			documentation = {
				auto_show = true,
				window = { border = "none" },
			},
		},
		sources = {
			default = { "lsp", "snippets", "buffer", "path" },
		},
	},
	config = function(_, opts)
		require("luasnip.loaders.from_vscode").lazy_load()
		require("blink.cmp").setup(opts)
	end,
}
