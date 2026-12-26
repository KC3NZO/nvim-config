return {
	"folke/tokyonight.nvim",
	lazy = false,
	priority = 1000,
	enabled = false, -- gruvbox-material is the active colorscheme
	opts = {
		style = "night",
		styles = {
			comments = { italic = true },
			keywords = { italic = true },
		},
		on_highlights = function(hl, c)
			-- The theme gives notifications the editor's background. Use the float background
			-- instead and keep the text color, which is different for each level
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

			-- By default these four have no background of their own. The other noice.nvim groups
			-- already look right
			hl.NoiceCmdlinePopup = { link = "NormalFloat" }
			hl.NoiceCmdline = { link = "NormalFloat" }
			hl.NoiceConfirm = { link = "NormalFloat" }
			hl.NoiceMini = { link = "NormalFloat" }
			hl.NoiceCmdlinePopupBorderCmdline = { link = "SnacksPickerInputBorder" }
			hl.NoiceCmdlinePopupTitleCmdline = { link = "SnacksPickerInputTitle" }
			hl.NoiceCmdlineIconCmdline = { link = "SnacksPickerInputTitle" }

			hl.SnacksPickerListBorder = { link = "SnacksPickerInputBorder" }
			hl.SnacksPickerPreviewBorder = { link = "SnacksPickerInputBorder" }
			hl.SnacksPickerListTitle = { link = "SnacksPickerInputTitle" }
			hl.SnacksPickerPreviewTitle = { link = "SnacksPickerInputTitle" }
		end,
	},
	init = function()
		vim.cmd.colorscheme("tokyonight-night")
	end,
}
