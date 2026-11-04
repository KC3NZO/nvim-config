-- return {
-- 	"folke/tokyonight.nvim",
-- 	lazy = false,
-- 	priority = 1000,
-- 	opts = {
-- 		style = "night",
-- 		styles = {
-- 			comments = { italic = true },
-- 			keywords = { italic = true },
-- 		},
-- 		on_highlights = function(hl, c)
-- 			hl.SnacksPickerInput = { bg = c.bg, fg = c.fg }
-- 			hl.SnacksPickerInputBorder = { bg = c.bg, fg = c.bg }
-- 			hl.SnacksPickerInputTitle = { bg = c.bg, fg = c.blue, bold = true }
-- 			hl.SnacksPickerList = { bg = c.bg_dark }
-- 			hl.SnacksPickerListBorder = { bg = c.bg_dark, fg = c.bg_dark }
-- 			hl.SnacksPickerListCursorLine = { bg = c.bg_highlight }
-- 			hl.SnacksPickerBoxTitle = { bg = c.bg_dark, fg = c.blue, bold = true }
-- 			hl.SnacksPickerPreviewBorder = { bg = c.bg, fg = c.bg }
-- 			hl.SnacksPickerPrompt = { fg = c.blue }
--
-- 			hl["@property.php"] = { fg = c.blue }
-- 			hl["@variable.php"] = { fg = c.fg }
-- 			hl["@punctuation.bracket"] = { fg = c.fg_dark }
-- 			hl["@variable.member.tsx"] = { fg = c.cyan }
-- 			hl["@constructor.tsx"] = { fg = c.orange }
-- 		end,
-- 	},
-- 	init = function()
-- 		vim.cmd.colorscheme("tokyonight-night")
-- 		-- vim.cmd([[colorscheme tokyonight-night]])
-- 	end,
-- }
-- return {
-- 	"folke/tokyonight.nvim",
-- 	lazy = false,
-- 	priority = 1000,
-- 	opts = {
-- 		style = "night",
-- 		styles = {
-- 			comments = { italic = true },
-- 			keywords = { italic = true },
-- 		},
--
-- 		on_highlights = function(hl, c)
-- 			local util = require("tokyonight.util")
--
-- 			-- یه رنگ برای همه‌ی float ها که چند درصد روشن‌تر از bg باشه
-- 			local float_bg = util.blend(c.fg, 0.0085, c.bg) -- 6% به سمت fg، خودت می‌تونی 0.04 تا 0.10 رو تست کنی
-- 			local cmd_bg = util.blend(c.fg, 0.02, c.bg) -- 6% به سمت fg، خودت می‌تونی 0.04 تا 0.10 رو تست کنی
-- 			local float_border = c.blue0 or c.border_highlight
--
-- 			-- پایه‌ی همه‌ی float های نیتیو نویم (hover, ui.select و ...)
-- 			-- hl.NormalFloat = { bg = float_bg }
-- 			-- hl.FloatBorder = { bg = float_bg, fg = float_border }
-- 			-- hl.FloatTitle = { bg = float_bg, fg = c.blue, bold = true }
--
-- 			-- snacks
-- 			-- hl.SnacksPickerInput = { bg = float_bg, fg = c.fg }
-- 			-- hl.SnacksPickerInputBorder = { bg = float_bg, fg = float_border }
-- 			-- hl.SnacksPickerInputTitle = { bg = float_bg, fg = c.orange, bold = true }
-- 			-- hl.SnacksPickerList = { bg = float_bg }
-- 			-- hl.SnacksPickerListBorder = { bg = float_bg, fg = float_bg }
-- 			-- hl.SnacksPickerListCursorLine = { bg = c.bg_highlight }
-- 			-- hl.SnacksPickerBoxTitle = { bg = float_bg, fg = c.blue, bold = true }
-- 			-- hl.SnacksPickerPreviewBorder = { bg = float_bg, fg = float_border }
-- 			-- hl.SnacksPickerPrompt = { fg = c.fg_dark }
--
-- 			-- vim.notify(hl.SnacksPickerInput.bg, "info")
-- 			-- print(hl.SnacksPickerInput)
--
-- 			-- noice: cmdline popup
-- 			-- hl.NoiceCmdlinePopup = { bg = hl.SnacksPickerInput.bg, fg = c.fg }
-- 			-- hl.NoiceCmdlinePopupBorder = { bg = hl.SnacksPickerInput.bg, fg = float_border }
-- 			-- hl.NoiceCmdlinePopupTitle = { bg = hl.SnacksPickerInput.bg, fg = c.blue, bold = true }
-- 			-- -- این‌ها per-format ست (Cmdline/Search/Filter/Lua/...)، اگه ست نکنی از بالایی fallback می‌کنن
-- 			-- hl.NoiceCmdlinePopupBorderCmdline = { bg = hl.SnacksPickerInput.bg, fg = float_border }
-- 			-- hl.NoiceCmdlinePopupBorderSearch = { bg = hl.SnacksPickerInput.bg, fg = float_border }
-- 			-- hl.NoiceCmdlinePopupBorderFilter = { bg = hl.SnacksPickerInput.bg, fg = float_border }
-- 			-- hl.NoiceCmdlinePopupBorderLua = { bg = hl.SnacksPickerInput.bg, fg = float_border }
--
-- 			-- hl.SnacksNotifierInfo = { link = "SnacksPickerInput" }
-- 			-- hl.SnacksNotifierBorderInfo = { link = "SnacksPickerInputBorder" }
-- 			--
-- 			-- hl.SnacksNotifierWarn = { link = "SnacksPickerInput" }
-- 			-- hl.SnacksNotifierBorderWarn = { link = "SnacksPickerInputBorder" }
-- 			--
-- 			-- hl.SnacksNotifierError = { link = "SnacksPickerInput" }
-- 			-- hl.SnacksNotifierBorderError = { link = "SnacksPickerInputBorder" }
-- 			--
-- 			-- hl.SnacksNotifierDebug = { link = "SnacksPickerInput" }
-- 			-- hl.SnacksNotifierBorderDebug = { link = "SnacksPickerInputBorder" }
-- 			--
-- 			-- hl.SnacksNotifierTrace = { link = "SnacksPickerInput" }
-- 			-- hl.SnacksNotifierBorderTrace = { link = "SnacksPickerInputBorder" }
-- 			-- -- noice: cmdline popup
-- 			-- hl.NoiceCmdlinePopup = { link = "SnacksPickerInput" }
-- 			-- hl.NoiceCmdlinePopupBorder = { link = "SnacksPickerInputBorder" }
-- 			-- hl.NoiceCmdlinePopupTitle = { link = "SnacksPickerInputTitle" }
-- 			--
-- 			-- -- این‌ها per-format ست (Cmdline/Search/Filter/Lua/...)
-- 			-- hl.NoiceCmdlinePopupBorderCmdline = { link = "SnacksPickerInputBorder" }
-- 			-- hl.NoiceCmdlinePopupBorderSearch = { link = "SnacksPickerInputBorder" }
-- 			-- hl.NoiceCmdlinePopupBorderFilter = { link = "SnacksPickerInputBorder" }
-- 			-- hl.NoiceCmdlinePopupBorderLua = { link = "SnacksPickerInputBorder" }
-- 			--
-- 			-- -- noice: popupmenu (منوی completion)
-- 			-- hl.NoicePopupmenu = { link = "SnacksPickerInputBorder" }
-- 			-- hl.NoicePopupmenuBorder = { link = "SnacksPickerInputBorder" }
-- 			-- hl.NoicePopupmenuSelected = { link = "SnacksPickerInputBorder" }
-- 			-- hl.NoicePopupmenuMatch = { link = "SnacksPickerInputBorder" }
-- 			--
-- 			-- hl.FloatBorder = {
-- 			-- 	bg = c.bg_float, -- رنگ پس‌زمینه حاشیه
-- 			-- 	fg = c.bg_float, -- رنگ خود خطوط حاشیه
-- 			-- }
-- 			--
-- 			-- -- اگر عنوان (Title) هم رنگش پنهان شد، می‌تونی رنگ اون رو اینجا جداگانه تنظیم کنی
-- 			-- hl.FloatTitle = {
-- 			-- 	bg = c.bg_float,
-- 			-- 	fg = c.blue, -- یا هر رنگی که برای متن عنوان دوست داری
-- 			-- }
--
-- 			hl["@property.php"] = { fg = c.blue }
-- 			hl["@variable.php"] = { fg = c.fg }
-- 			hl["@punctuation.bracket"] = { fg = c.fg_dark }
-- 			hl["@variable.member.tsx"] = { fg = c.cyan }
-- 			hl["@constructor.tsx"] = { fg = c.orange }
-- 		end,
-- 	},
-- 	init = function()
-- 		vim.cmd.colorscheme("tokyonight-night")
-- 		local function fix_float_bg()
-- 			local links = {
-- 				SnacksNotifierDebug = "NormalFloat",
-- 				SnacksNotifierError = "NormalFloat",
-- 				SnacksNotifierInfo = "NormalFloat",
-- 				SnacksNotifierTrace = "NormalFloat",
-- 				SnacksNotifierWarn = "NormalFloat",
-- 				NoiceCmdline = "NormalFloat",
-- 				NoiceCmdlinePopup = "NormalFloat",
-- 				NoiceMini = "NormalFloat",
-- 				NoiceConfirm = "NormalFloat",
-- 			}
-- 			for hl, target in pairs(links) do
-- 				vim.api.nvim_set_hl(0, hl, { link = target, force = true })
-- 			end
-- 		end
--
-- 		vim.api.nvim_create_autocmd("ColorScheme", {
-- 			group = vim.api.nvim_create_augroup("fix-float-bg", { clear = true }),
-- 			callback = fix_float_bg,
-- 		})
-- 		fix_float_bg()
-- 		-- vim.cmd([[colorscheme tokyonight-night]])
-- 	end,
-- }
return {
	"folke/tokyonight.nvim",
	lazy = false,
	priority = 1000,
	enabled = false,
	opts = {
		style = "night",
		styles = {
			comments = { italic = true },
			keywords = { italic = true },
		},
		on_highlights = function(hl, c)
			-- ============================================================
			-- Snacks.notifier
			-- خود tokyonight (lua/tokyonight/groups/snacks.lua) برای هر ۵ سطح
			-- هم روی بدنه هم روی بوردر صریحاً bg = c.bg گذاشته (عین bg اصلی
			-- ادیتور). فقط bg رو عوض می‌کنیم، fg (که per-level رنگ‌بندی شده:
			-- قرمز برای Error، نارنجی برای Warn و...) دست نمی‌خوریم.
			for _, level in ipairs({ "Debug", "Error", "Info", "Trace", "Warn" }) do
				local body = "SnacksNotifier" .. level
				local border = "SnacksNotifierBorder" .. level
				if hl[body] then
					hl[body].bg = c.bg_float
				end
				if hl[border] then
					hl[border].bg = c.bg_float
				end
			end

			-- ============================================================
			-- noice.nvim
			-- طبق جدول رسمی highlight groups خودش، فقط این ۴ تا به Normal/MsgArea
			-- لینک میشن که هیچ‌کدوم bg مجزا ندارن. بقیه (NoicePopup, NoiceSplit,
			-- NoicePopupmenu*, ...) از قبل درست NormalFloat/Pmenu می‌گیرن، دست‌کاری
			-- نمی‌خوان.

			hl.NoiceCmdlinePopup = { link = "NormalFloat" }
			hl.NoiceCmdline = { link = "NormalFloat" }
			hl.NoiceConfirm = { link = "NormalFloat" }
			hl.NoiceMini = { link = "NormalFloat" }
			hl.NoiceCmdlinePopupBorderCmdline = { link = "SnacksPickerInputBorder" }
			hl.NoiceCmdlinePopupTitleCmdline = { link = "SnacksPickerInputTitle" }
			hl.NoiceCmdlineIconCmdline = { link = "SnacksPickerInputTitle" }
			-- hl.NoiceCmdlinePopupTitleLua = {}

			hl.SnacksPickerListBorder = { link = "SnacksPickerInputBorder" }
			hl.SnacksPickerPreviewBorder = { link = "SnacksPickerInputBorder" }
			hl.SnacksPickerListTitle = { link = "SnacksPickerInputTitle" }
			hl.SnacksPickerPreviewTitle = { link = "SnacksPickerInputTitle" }

			-- روتیشن treesitter خودت
			-- hl["@property.php"] = { fg = c.blue }
			-- hl["@variable.php"] = { fg = c.fg }
			-- hl["@punctuation.bracket"] = { fg = c.fg_dark }
			-- hl["@variable.member.tsx"] = { fg = c.cyan }
			-- hl["@constructor.tsx"] = { fg = c.orange }
		end,
	},
	init = function()
		vim.cmd.colorscheme("tokyonight-night")
	end,
}
