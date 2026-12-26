return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim", "folke/snacks.nvim" },
	config = function()
		local harpoon = require("harpoon")
		harpoon:setup({
			settings = {
				save_on_toggle = true,
				sync_on_ui_close = true,
			},
		})

		local keymap = vim.keymap.set

		keymap("n", "<leader>ha", function()
			harpoon:list():add()
		end, { desc = "Harpoon Add File" })

		keymap("n", "<leader>he", function()
			harpoon.ui:toggle_quick_menu(harpoon:list())
		end, { desc = "Harpoon Quick Menu" })

		-- 0 is the tenth file, like the 0 key on the number row
		for key = 0, 9 do
			local idx = key == 0 and 10 or key
			keymap("n", "<leader>h" .. key, function()
				harpoon:list():select(idx)
			end, { desc = "Harpoon to File " .. idx })
		end

		keymap("n", "<C-S-P>", function()
			harpoon:list():prev()
		end, { desc = "Harpoon Prev" })

		keymap("n", "<C-S-N>", function()
			harpoon:list():next()
		end, { desc = "Harpoon Next" })

		-- Harpoon's own remove functions leave a gap in the list. Rebuilding it without
		-- the item closes the gap and keeps the length right, as saving the quick menu does.
		local function remove_at(idx)
			local list = harpoon:list()
			local remaining = {}

			for i, value in ipairs(list:display()) do
				if i ~= idx and value ~= "" then
					table.insert(remaining, value)
				end
			end

			list:resolve_displayed(remaining, #remaining)
		end

		-- حذف فایل جاری از لیست harpoon
		keymap("n", "<leader>hr", function()
			local list = harpoon:list()
			local current_file = vim.fn.expand("%:p")

			if current_file == "" then
				return
			end

			for i = 1, list:length() do
				local item = list:get(i)
				if item and vim.fn.fnamemodify(item.value, ":p") == current_file then
					remove_at(i)
					return
				end
			end

			vim.notify("This file is not in the Harpoon list", vim.log.levels.WARN)
		end, { desc = "Harpoon Remove Current Buffer" })

		-- ریست کامل لیست harpoon
		keymap("n", "<leader>hR", function()
			harpoon:list():clear()
		end, { desc = "Harpoon Reset List" })

		local harpoon_picker = nil

		local function jump_to_idx(picker, idx)
			local item
			for _, it in ipairs(picker:items()) do
				if it.idx == idx then
					item = it
					break
				end
			end
			if not item then
				return
			end
			picker:close()
			harpoon_picker = nil
			harpoon:list():select(item.idx)
		end

		local function toggle_harpoon_with_snacks()
			if harpoon_picker and harpoon_picker:is_focused() then
				harpoon_picker:close()
				harpoon_picker = nil
				return
			end

			local harpoon_files = harpoon:list()
			local items = {}
			local list_actions = {}
			local list_keys = {
				["r"] = "remove_item",
				["R"] = "reset_list",
				["<Tab>"] = false, -- غیرفعال کردن select چندتایی
				["<S-Tab>"] = false,
			}

			for i = 1, harpoon_files:length() do
				local item = harpoon_files:get(i)
				if item then
					table.insert(items, {
						idx = i,
						file = item.value,
						text = string.format("%d: %s", i, item.value),
						pos = item.context and { item.context.row or 1, item.context.col or 0 } or nil,
					})
				end
			end

			for key = 0, 9 do
				list_actions["jump_" .. key] = function(picker)
					jump_to_idx(picker, key == 0 and 10 or key)
				end
				list_keys["h" .. key] = "jump_" .. key
			end

			function list_actions.remove_item(picker, item)
				if not item then
					return
				end
				remove_at(item.idx)
				picker:close()
				harpoon_picker = nil
				toggle_harpoon_with_snacks() -- رفرش با لیست جدید
			end

			function list_actions.reset_list(picker)
				harpoon:list():clear()
				picker:close()
				harpoon_picker = nil
				toggle_harpoon_with_snacks() -- رفرش با لیست خالی
			end

			harpoon_picker = Snacks.picker.pick({
				items = items,
				prompt = " 󰘸 ",
				title = "Harpoon",
				focus = "list",
				layout = {
					preset = "vscode",
					-- layout = {
					-- 	box = "vertical",
					-- 	backdrop = true,
					-- 	width = 0.6,
					-- 	height = 0.6, -- height کاهش‌یافته
					-- 	border = "none",
					-- 	{
					-- 		win = "input",
					-- 		height = 1,
					-- 		title = "Hapoon",
					-- 		title_pos = "left",
					-- 		border = { " ", " ", " ", " ", " ", " ", " ", " " },
					-- 	}, -- برگردوندن input، ولی بی‌ظاهر
					-- 	{
					-- 		box = "horizontal",
					-- 		{
					-- 			win = "list",
					-- 			title = "Harpooned",
					-- 			title_pos = "left",
					-- 			border = { " ", " ", " ", " ", " ", " ", " ", " " },
					-- 		},
					-- 		{
					-- 			win = "preview",
					-- 			title = "Preview",
					-- 			title_pos = "left",
					-- 			border = { " ", " ", " ", " ", " ", " ", " ", " " },
					-- 			width = 0.5,
					-- 		},
					-- 	},
					-- },
				},
				actions = list_actions,
				win = { list = { keys = list_keys } },
				format = function(item, picker)
					local ret = Snacks.picker.format.file(item, picker)
					local idx_text = Snacks.picker.util.align(tostring(item.idx), 2)
					table.insert(ret, 1, { idx_text .. " ", "SnacksPickerIdx" })
					return ret
				end,
				confirm = function(picker, item)
					if not item then
						return
					end
					picker:close()
					harpoon_picker = nil
					harpoon:list():select(item.idx)
				end,
				on_close = function()
					harpoon_picker = nil
				end,
			})
		end

		keymap("n", "<leader>hl", toggle_harpoon_with_snacks, { desc = "Harpoon (Snacks UI)" })
	end,
}
