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

		for i = 0, 9 do
			keymap("n", "<leader>h" .. i, function()
				harpoon:list():select(i)
			end, { desc = "Harpoon to File " .. i })
		end

		keymap("n", "<C-S-P>", function()
			harpoon:list():prev()
		end, { desc = "Harpoon Prev" })

		keymap("n", "<C-S-N>", function()
			harpoon:list():next()
		end, { desc = "Harpoon Next" })

		--- سلام دنیای

		-- حذف فایل جاری از لیست harpoon
		vim.keymap.set("n", "<leader>hr", function()
			local list = harpoon:list()
			-- استفاده از expand خیلی سریع‌تر و تمیزتر از ترکیب api و fnamemodify است
			local current_file = vim.fn.expand("%:p")

			if current_file == "" then
				return
			end

			local items = list.items
			for i = 1, #items do
				local item = items[i]
				-- بررسی وجود آیتم و تبدیل مقدار هارپون به مسیر مطلق برای مقایسه دقیق
				if item and vim.fn.fnamemodify(item.value, ":p") == current_file then
					-- حذف بهینه‌ی آیتم در سطح زبان C بدون گذاشتن حفره nil
					-- خود table.remove بقیه آیتم‌ها رو شیفت میده و طول تیبل رو درست می‌کنه
					table.remove(items, i)
					return
				end
			end

			print("File couldn't found in Harpoon list")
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
			for i, item in ipairs(harpoon_files.items) do
				table.insert(items, {
					idx = i,
					file = item.value,
					text = string.format("%d: %s", i, item.value),
					pos = item.context and { item.context.row or 1, item.context.col or 0 } or nil,
				})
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
				actions = {
					jump_1 = function(picker)
						jump_to_idx(picker, 1)
					end,
					jump_2 = function(picker)
						jump_to_idx(picker, 2)
					end,
					jump_3 = function(picker)
						jump_to_idx(picker, 3)
					end,
					jump_4 = function(picker)
						jump_to_idx(picker, 4)
					end,
					jump_5 = function(picker)
						jump_to_idx(picker, 5)
					end,
					jump_6 = function(picker)
						jump_to_idx(picker, 6)
					end,
					jump_7 = function(picker)
						jump_to_idx(picker, 7)
					end,
					jump_8 = function(picker)
						jump_to_idx(picker, 8)
					end,
					jump_9 = function(picker)
						jump_to_idx(picker, 9)
					end,
					jump_0 = function(picker)
						jump_to_idx(picker, 0)
					end,
					remove_item = function(picker, item)
						harpoon:list():remove_at(item.idx)
						picker:close()
						harpoon_picker = nil
						toggle_harpoon_with_snacks() -- رفرش با لیست جدید
					end,
					reset_list = function(picker)
						harpoon:list():clear()
						picker:close()
						harpoon_picker = nil
						toggle_harpoon_with_snacks() -- رفرش با لیست خالی
					end,
				},
				win = {
					list = {
						keys = {
							["h0"] = "jump_0",
							["h1"] = "jump_1",
							["h2"] = "jump_2",
							["h3"] = "jump_3",
							["h4"] = "jump_4",
							["h5"] = "jump_5",
							["h6"] = "jump_6",
							["h7"] = "jump_7",
							["h8"] = "jump_8",
							["h9"] = "jump_9",
							["r"] = "remove_item",
							["R"] = "reset_list",
							["<Tab>"] = false, -- غیرفعال کردن select چندتایی
							["<S-Tab>"] = false,
						},
					},
				},
				format = function(item, picker)
					local ret = Snacks.picker.format.file(item, picker)
					local idx_text = Snacks.picker.util.align(tostring(item.idx), 2)
					table.insert(ret, 1, { idx_text .. " ", "SnacksPickerIdx" })
					return ret
				end,
				confirm = function(picker, item)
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
