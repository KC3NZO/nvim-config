-- Hidden from the file and grep pickers
local excludedirs = {
	"/.git",
	"/.github",
	"__pycache__",
	"dist",
	"build",
	".venv",
	"venv",
	"vendor",
	"storage",
	"node_modules",
}

-- Loaded on first use, because snacks.nvim may not be available yet while lazy.nvim reads this file
local function explorer_action(name)
	return function(...)
		return require("customizations.snacks.picker.explorer.actions")[name](...)
	end
end

-- Spaces instead of lines: keeps the padding and the title without a visible border
local borderless = { " ", " ", " ", " ", " ", " ", " ", " " }

return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	---@type snacks.config
	opts = {
		bigfile = { enabled = true },
		dashboard = {
			enabled = true,
			sections = {
				function(dashboard)
					return require("customizations.snacks.dashboard.ronin").section(dashboard)
				end,
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				{ section = "startup" },
			},
		},
		explorer = { enabled = true, trash = true, replace_netrw = true },
		indent = {
			enabled = true,
			animate = { enabled = true },
		},
		input = {
			enabled = true,
			icon = " ",
			expand = true,
			prompt_pos = "title",
			win = {
				title_pos = "left",
				title = "{title}",
			},
		},
		animate = {
			enabled = true,
			duration = 20,
			easing = "linear",
			fps = 120,
		},
		picker = {
			enabled = true,
			win = {
				input = {
					style = "borderless",
					keys = {
						["<C-l>"] = { "confirm", mode = { "i", "n" } },
					},
				},
				list = {
					style = "borderless",
					keys = {
						["<C-l>"] = { "confirm", mode = { "n" } },
					},
				},
				preview = {
					style = "borderless",
				},
			},
			sources = {
				buffers = {
					prompt = "  ",
					title = "Find Buffers",
				},
				command_history = {
					prompt = "  ",
					title = "Command History",
				},
				explorer = {
					hidden = true,
					ignored = true,
					prompt = " 󰙅 ",
					title = "Explorer",
					actions = {
						explorer_del = explorer_action("explorer_del"),
						explorer_add = explorer_action("explorer_add"),
						explorer_copy = explorer_action("explorer_copy"),
					},
					layout = { preset = "default", preview = true },
					jump = { close = true },
				},
				files = {
					hidden = true,
					ignored = true,
					prompt = "  ",
					title = "Find File",
					exclude = excludedirs,
				},
				git_status = {
					prompt = "  ",
				},
				git_diff = {
					prompt = "  ",
				},
				git_branches = {
					prompt = "  ",
				},
				git_files = {
					prompt = "  ",
				},
				colorschemes = {
					prompt = "  ",
				},
				diagnostics = {
					prompt = "  ",
				},
				grep = {
					prompt = " 󱩾 ",
					title = "Grep",
					jump = {
						close = true,
					},
					exclude = excludedirs,
				},
				help = {
					prompt = " 󰞋 ",
					title = "Help",
				},
				keymaps = {
					prompt = "   ",
					title = "Keymaps",
				},
				recent = {
					prompt = "  ",
					title = "Recent Files",
				},
				projects = {
					prompt = "  ",
					title = "Projects",
				},
				lsp_symbols = {
					prompt = " L ",
					layout = {
						preset = "ivy",
						preview = "main",
					},
				},
				smart = {
					prompt = " 󱡴 ",
					title = "Smart Find",
				},
				select = {
					prompt = "  ",
					layout = {
						preset = "select",
					},
				},
				lines = {
					prompt = " 󰦨 ",
				},
			},

			layouts = {
				default = {
					layout = {
						box = "vertical",
						backdrop = {},
						width = 0.8,
						height = 0.8,
						border = "none",
						{
							win = "input",
							height = 1,
							title = "{title} {live} {flags}",
							icon_pos = "title",
							title_pos = "left",
						},
						{
							box = "horizontal",
							{
								win = "list",
								title = "Match",
								title_pos = "left",
							},
							{
								win = "preview",
								title = "Preview",
								title_pos = "left",
							},
						},
					},
				},
				select = {
					layout = {
						box = "vertical",
						backdrop = {},
						border = "none",
						width = 0.35,
						height = 0.3,
						{
							win = "input",
							height = 1,
							title = "{title}",
							title_pos = "left",
						},
						{
							win = "list",
							title_pos = "left",
							title = "Options",
						},
					},
				},
				vscode = {
					hidden = { "preview" },
					layout = {
						backdrop = false,
						row = 1,
						width = 0.4,
						min_width = 80,
						height = 0.4,
						border = "none",
						box = "vertical",
						{
							win = "input",
							height = 1,
							title = "{title} {live} {flags}",
							title_pos = "left",
						},
						{ win = "list", border = "hpad" },
						{ win = "preview", title = "{preview}", border = true },
					},
				},
				ivy = {
					layout = {
						box = "vertical",
						backdrop = false,
						row = -1,
						width = 0,
						height = 0.4,
						title_pos = "left",
						border = "none",
						{ win = "input", height = 1, title_pos = "left", title = "{title} {live} {flags}" },
						{
							box = "horizontal",
							{ win = "list", border = "none" },
							{ win = "preview", title = "{preview}", border = "none", width = 0.6 },
						},
					},
				},
			},
		},

		notifier = {
			enabled = true,
			padding = true,
			timeout = 3000,
			-- The title on the left, the time and icon on the right, a line below them, then the message
			style = function(buf, notif, ctx)
				vim.api.nvim_buf_set_lines(buf, 0, 1, false, { "", "" })
				vim.api.nvim_buf_set_lines(buf, 2, -1, false, vim.split(notif.msg, "\n"))

				vim.api.nvim_buf_set_extmark(buf, ctx.ns, 0, 0, {
					virt_text = { { "" }, { notif.title or "", ctx.hl.title } },
					virt_text_win_col = 0,
					priority = 10,
				})

				vim.api.nvim_buf_set_extmark(buf, ctx.ns, 0, 0, {
					virt_text = {
						{ os.date(ctx.notifier.opts.date_format, notif.added), ctx.hl.title },
						{ " " },
						{ notif.icon, ctx.hl.icon },
						{ " " },
					},
					virt_text_pos = "right_align",
					priority = 10,
				})

				vim.api.nvim_buf_set_extmark(buf, ctx.ns, 1, 0, {
					virt_text = { { string.rep("━", vim.o.columns - 2), ctx.hl.border } },
					virt_text_win_col = 0,
					priority = 10,
				})
			end,
		},
		quickfile = { enabled = true },
		scope = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = true },
		words = { enabled = true },

		styles = {
			borderless = {
				border = borderless,
			},
			input = {
				border = borderless,
			},
			notification = {
				border = "single",
				winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder,CursorLine:NormalFloat",
			},
			notification_history = {
				border = "single",
			},
		},
	},
	keys = {
		-- Most used
		{
			"<leader>,",
			function()
				Snacks.picker.buffers()
			end,
			desc = "Buffers",
		},
		{
			"<leader>/",
			function()
				Snacks.picker.grep()
			end,
			desc = "Grep",
		},
		{
			"<leader>:",
			function()
				Snacks.picker.command_history()
			end,
			desc = "Command History",
		},
		{
			"<leader>.",
			function()
				Snacks.picker.files()
			end,
			desc = "Find Files",
		},
		{
			"<leader>n",
			function()
				Snacks.picker.notifications()
			end,
			desc = "Notification History",
		},
		{
			"<leader>e",
			function()
				Snacks.explorer()
			end,
			desc = "File Explorer",
		},
		{
			"<leader>sf",
			function()
				Snacks.picker.smart()
			end,
			desc = "Smart Find Files",
		},
		-- Find
		{
			"<leader>f.",
			function()
				Snacks.picker.files()
			end,
			desc = "Find Files",
		},
		{
			"<leader>fb",
			function()
				Snacks.picker.buffers()
			end,
			desc = "Find Buffers",
		},
		{
			"<leader>fc",
			function()
				Snacks.picker.files({
					cwd = vim.fn.stdpath("config"),
					title = "Config Files",
					prompt = "  ",
					win = {
						input = {
							title = "Find Config Files",
						},
					},
				})
			end,
			desc = "Find Config File",
		},
		{
			"<leader>fg",
			function()
				Snacks.picker.git_files()
			end,
			desc = "Find Git Files",
		},
		{
			"<leader>fp",
			function()
				Snacks.picker.projects()
			end,
			desc = "Projects",
		},
		{
			"<leader>fr",
			function()
				Snacks.picker.recent()
			end,
			desc = "Recent",
		},
		-- Buffers
		{
			"<leader>bd",
			function()
				Snacks.bufdelete()
			end,
			desc = "Delete Current Buffer",
		},
		{
			"<leader>bo",
			function()
				Snacks.bufdelete({
					filter = function(num)
						return num ~= vim.api.nvim_get_current_buf()
					end,
				})
			end,
			desc = "Delete Other Buffers",
		},
		{
			"<leader>ba",
			function()
				Snacks.bufdelete.all()
			end,
			desc = "Delete All Buffers",
		},
		-- Git
		{
			"<leader>gb",
			function()
				Snacks.picker.git_branches()
			end,
			desc = "Git Branches",
		},
		{
			"<leader>gl",
			function()
				Snacks.picker.git_log()
			end,
			desc = "Git Log",
		},
		{
			"<leader>gL",
			function()
				Snacks.picker.git_log_line()
			end,
			desc = "Git Log Line",
		},
		{
			"<leader>gs",
			function()
				Snacks.picker.git_status()
			end,
			desc = "Git Status",
		},
		{
			"<leader>gS",
			function()
				Snacks.picker.git_stash()
			end,
			desc = "Git Stash",
		},
		{
			"<leader>gd",
			function()
				Snacks.picker.git_diff()
			end,
			desc = "Git Diff (Hunks)",
		},
		{
			"<leader>gf",
			function()
				Snacks.picker.git_log_file()
			end,
			desc = "Git Log File",
		},
		-- GitHub
		{
			"<leader>gi",
			function()
				Snacks.picker.gh_issue()
			end,
			desc = "GitHub Issues (open)",
		},
		{
			"<leader>gI",
			function()
				Snacks.picker.gh_issue({ state = "all" })
			end,
			desc = "GitHub Issues (all)",
		},
		{
			"<leader>gp",
			function()
				Snacks.picker.gh_pr()
			end,
			desc = "GitHub Pull Requests (open)",
		},
		{
			"<leader>gP",
			function()
				Snacks.picker.gh_pr({ state = "all" })
			end,
			desc = "GitHub Pull Requests (all)",
		},
		-- Grep
		{
			"<leader>sb",
			function()
				Snacks.picker.lines()
			end,
			desc = "Buffer Lines",
		},
		{
			"<leader>sB",
			function()
				Snacks.picker.grep_buffers()
			end,
			desc = "Grep Open Buffers",
		},
		{
			"<leader>sg",
			function()
				Snacks.picker.grep()
			end,
			desc = "Grep",
		},
		{
			"<leader>sw",
			function()
				Snacks.picker.grep_word()
			end,
			desc = "Visual selection or word",
			mode = { "n", "x" },
		},
		-- Search
		{
			'<leader>s"',
			function()
				Snacks.picker.registers()
			end,
			desc = "Registers",
		},
		{
			"<leader>s/",
			function()
				Snacks.picker.search_history()
			end,
			desc = "Search History",
		},
		{
			"<leader>sa",
			function()
				Snacks.picker.autocmds()
			end,
			desc = "Autocmds",
		},
		{
			"<leader>sc",
			function()
				Snacks.picker.command_history()
			end,
			desc = "Command History",
		},
		{
			"<leader>st",
			function()
				Snacks.picker.todo_comments({
					prompt = " 󱆿 ",
				})
			end,
			desc = "Todo Comments",
		},
		{
			"<leader>sC",
			function()
				Snacks.picker.commands()
			end,
			desc = "Commands",
		},
		{
			"<leader>sd",
			function()
				Snacks.picker.diagnostics()
			end,
			desc = "Diagnostics",
		},
		{
			"<leader>sD",
			function()
				Snacks.picker.diagnostics_buffer()
			end,
			desc = "Buffer Diagnostics",
		},
		{
			"<leader>sh",
			function()
				Snacks.picker.help()
			end,
			desc = "Help Pages",
		},
		{
			"<leader>sH",
			function()
				Snacks.picker.highlights()
			end,
			desc = "Highlights",
		},
		{
			"<leader>si",
			function()
				Snacks.picker.icons()
			end,
			desc = "Icons",
		},
		{
			"<leader>sj",
			function()
				Snacks.picker.jumps()
			end,
			desc = "Jumps",
		},
		{
			"<leader>sk",
			function()
				Snacks.picker.keymaps()
			end,
			desc = "Keymaps",
		},
		{
			"<leader>sl",
			function()
				Snacks.picker.loclist()
			end,
			desc = "Location List",
		},
		{
			"<leader>sm",
			function()
				Snacks.picker.marks()
			end,
			desc = "Marks",
		},
		{
			"<leader>sM",
			function()
				Snacks.picker.man()
			end,
			desc = "Man Pages",
		},
		{
			"<leader>sp",
			function()
				Snacks.picker.lazy()
			end,
			desc = "Search for Plugin Spec",
		},
		{
			"<leader>sq",
			function()
				Snacks.picker.qflist()
			end,
			desc = "Quickfix List",
		},
		{
			"<leader>sR",
			function()
				Snacks.picker.resume()
			end,
			desc = "Resume",
		},
		{
			"<leader>su",
			function()
				Snacks.picker.undo()
			end,
			desc = "Undo History",
		},
		{
			"<leader>uC",
			function()
				Snacks.picker.colorschemes()
			end,
			desc = "Colorschemes",
		},
		-- LSP
		{
			"gd",
			function()
				Snacks.picker.lsp_definitions()
			end,
			desc = "Goto Definition",
		},
		{
			"gD",
			function()
				Snacks.picker.lsp_declarations()
			end,
			desc = "Goto Declaration",
		},
		{
			"grr", -- replaces Neovim's default. A plain "gr" would have to wait for grn, gra and the others
			function()
				Snacks.picker.lsp_references()
			end,
			desc = "References",
		},
		{
			"gI",
			function()
				Snacks.picker.lsp_implementations()
			end,
			desc = "Goto Implementation",
		},
		{
			"gy",
			function()
				Snacks.picker.lsp_type_definitions()
			end,
			desc = "Goto T[y]pe Definition",
		},
		{
			"gai",
			function()
				Snacks.picker.lsp_incoming_calls()
			end,
			desc = "C[a]lls Incoming",
		},
		{
			"gao",
			function()
				Snacks.picker.lsp_outgoing_calls()
			end,
			desc = "C[a]lls Outgoing",
		},
		{
			"<leader>ss",
			function()
				Snacks.picker.lsp_symbols()
			end,
			desc = "LSP Symbols",
		},
		{
			"<leader>sS",
			function()
				Snacks.picker.lsp_workspace_symbols()
			end,
			desc = "LSP Workspace Symbols",
		},
		-- Other
		{
			"<leader>z",
			function()
				Snacks.zen()
			end,
			desc = "Toggle Zen Mode",
		},
		{
			"<leader>Z",
			function()
				Snacks.zen.zoom()
			end,
			desc = "Toggle Zoom",
		},
		{
			"<leader>s.",
			function()
				Snacks.scratch()
			end,
			desc = "Toggle Scratch Buffer",
		},
		{
			"<leader>S",
			function()
				Snacks.scratch.select()
			end,
			desc = "Select Scratch Buffer",
		},
		{
			"<leader>cR",
			function()
				Snacks.rename.rename_file()
			end,
			desc = "Rename File",
		},
		{
			"<leader>gB",
			function()
				Snacks.gitbrowse()
			end,
			desc = "Git Browse",
			mode = { "n", "v" },
		},
		{
			"<leader>gg",
			function()
				Snacks.lazygit()
			end,
			desc = "Lazygit",
		},
		{
			"<leader>un",
			function()
				Snacks.notifier.hide()
			end,
			desc = "Dismiss All Notifications",
		},
		{
			"<c-/>",
			function()
				Snacks.terminal()
			end,
			desc = "Toggle Terminal",
		},
		{
			"<c-_>", -- what some terminals send for <C-/>
			function()
				Snacks.terminal()
			end,
			desc = "which_key_ignore",
		},
		{
			"]]",
			function()
				Snacks.words.jump(vim.v.count1)
			end,
			desc = "Next Reference",
			mode = { "n", "t" },
		},
		{
			"[[",
			function()
				Snacks.words.jump(-vim.v.count1)
			end,
			desc = "Prev Reference",
			mode = { "n", "t" },
		},
		{
			"<leader>N",
			desc = "Neovim News",
			function()
				Snacks.win({
					file = vim.api.nvim_get_runtime_file("doc/news.txt", false)[1],
					width = 0.6,
					height = 0.6,
					wo = {
						spell = false,
						wrap = false,
						signcolumn = "yes",
						statuscolumn = " ",
						conceallevel = 3,
					},
				})
			end,
		},
	},
	init = function()
		require("customizations.snacks.dashboard.page").setup()

		vim.api.nvim_create_autocmd("User", {
			pattern = "VeryLazy",
			callback = function()
				-- Global helpers for debugging: dd() inspects values, bt() shows a backtrace
				_G.dd = function(...)
					Snacks.debug.inspect(...)
				end
				_G.bt = function()
					Snacks.debug.backtrace()
				end

				-- Use dd() for the `:=` command too
				if vim.fn.has("nvim-0.11") == 1 then
					vim._print = function(_, ...)
						dd(...)
					end
				else
					vim.print = _G.dd
				end

				-- Always get file icons from nvim-web-devicons
				local snacks_util = require("snacks.util")
				local orig_icon = snacks_util.icon
				snacks_util.icon = function(name, cat, opts)
					if cat == "file" and name then
						return require("nvim-web-devicons").get_icon(
							vim.fn.fnamemodify(name, ":t"),
							nil,
							{ default = true }
						)
					end
					return orig_icon(name, cat, opts)
				end

				-- Toggles
				Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
				Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
				Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
				Snacks.toggle.diagnostics():map("<leader>ud")
				Snacks.toggle.line_number():map("<leader>ul")
				Snacks.toggle
					.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 })
					:map("<leader>uc")
				Snacks.toggle.treesitter():map("<leader>uT")
				Snacks.toggle
					.option("background", { off = "light", on = "dark", name = "Dark Background" })
					:map("<leader>ub")
				-- Snacks' own inlay hints toggle only changes the current buffer, so new files would
				-- show the hints again
				Snacks.toggle
					.new({
						name = "Inlay Hints",
						get = function()
							return vim.lsp.inlay_hint.is_enabled()
						end,
						set = function(state)
							vim.lsp.inlay_hint.enable(state)
						end,
					})
					:map("<leader>uh")
				Snacks.toggle.indent():map("<leader>ug")
				Snacks.toggle.dim():map("<leader>uD")

				-- blink.cmp reads this table while it runs, so changes work right away
				local blink_config = require("blink.cmp.config")
				local trigger = blink_config.completion.trigger

				Snacks.toggle
					.new({
						name = "Completion (blink.cmp)",
						get = function()
							return vim.g.blink_cmp_enabled ~= false
						end,
						set = function(state)
							vim.g.blink_cmp_enabled = state
						end,
					})
					:map("<leader>ce")

				Snacks.toggle
					.new({
						name = "Completion Auto-trigger",
						get = function()
							return trigger.show_on_keyword
						end,
						set = function(state)
							trigger.show_on_keyword = state
							trigger.show_on_trigger_character = state
							trigger.show_on_insert_on_trigger_character = state
							trigger.show_on_accept_on_trigger_character = state
						end,
					})
					:map("<leader>ca")
			end,
		})
	end,
}
