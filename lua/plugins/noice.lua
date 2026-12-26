return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = { "MunifTanjim/nui.nvim" },
	opts = {
		---@type NoiceConfigViews
		views = {
			confirm = {
				border = {
					style = "single",
					padding = { 0, 0 },
					text = {
						top_align = "left",
					},
				},
			},
			cmdline_popup = {
				border = {
					style = "single",
					padding = { 0, 1 },
					text = {
						top_align = "left",
					},
				},
			},
			cmdline_input = {
				border = {
					text = {
						top_align = "left",
					},
				},
			},
			popupmenu = {
				relative = "editor",
				border = { style = "none" },
				position = { row = "50%", col = "50%" },
				size = { width = 60, height = 10 },
			},
		},
		cmdline = {
			enabled = true,
			format = {
				cmdline = {
					icon = "",
				},
				confirm = {
					icon = "",
				},
				filter = {
					icon = "",
					title = " Bash ",
				},
			},
		},
		lsp = {
			progress = {
				enabled = false, -- lualine shows it
			},
			-- Use Treesitter to highlight the markdown in hover docs and signature help
			override = {
				["vim.lsp.util.convert_input_to_markdown_lines"] = true,
				["vim.lsp.util.stylize_markdown"] = true,
			},
		},
		presets = {
			bottom_search = true, -- use a classic bottom cmdline for search
			command_palette = true, -- position the cmdline and popupmenu together
			long_message_to_split = true, -- long messages will be sent to a split
			inc_rename = false, -- enables an input dialog for inc-rename.nvim
			lsp_doc_border = false, -- add a border to hover docs and signature help
		},

		messages = { enabled = true },
		routes = {
			-- The output of :! commands
			{
				filter = {
					event = "msg_show",
					kind = { "shell_out", "shell_err" },
				},
				view = "popup", -- or "split" for a window at the bottom
				opts = {
					title = "  Shell Output ",
					border = {
						style = "single",
						padding = { 0, 1 },
						text = {
							top = "  Shell Output ",
							top_align = "left",
						},
					},
				},
			},
			{
				filter = { event = "msg_show", kind = "confirm" },
				view = "confirm",
			},
			{
				filter = { event = "msg_show", kind = "confirm_sub" },
				view = "confirm",
			},
		},
	},
}
