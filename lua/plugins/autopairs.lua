return {
	"windwp/nvim-autopairs",
	event = "InsertEnter",
	config = function()
		local npairs = require("nvim-autopairs")
		local Rule = require("nvim-autopairs.rule")
		local cond = require("nvim-autopairs.conds")

		npairs.setup({
			check_ts = true, -- treesitter-aware، پرانتز تو کامنت/استرینگ رو پیر نمی‌کنه
			map_cr = true, -- همین باعث میشه Enter بین () [] {} خودش split-with-indent بشه
		})

		-- همون رفتار split-with-indent رو برای > < هم فعال کن
		npairs.add_rules({
			Rule(">", "<", { "html", "javascriptreact", "typescriptreact", "vue", "svelte" })
				:with_pair(cond.none()) -- خودش <> وارد نکنه، این کار ts-autotag رو انجام میده
				:with_move(cond.none())
				:with_del(cond.none()),
		})
	end,
}
