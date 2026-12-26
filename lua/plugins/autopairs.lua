return {
	"windwp/nvim-autopairs",
	event = "InsertEnter",
	config = function()
		local npairs = require("nvim-autopairs")
		local Rule = require("nvim-autopairs.rule")
		local cond = require("nvim-autopairs.conds")

		npairs.setup({
			check_ts = true, -- use Treesitter to skip places like strings
			map_cr = true, -- <CR> between (), [] or {} opens an indented line
		})

		-- Do the same for <CR> between > and <
		npairs.add_rules({
			Rule(">", "<", { "html", "javascriptreact", "typescriptreact", "vue", "svelte" })
				:with_pair(cond.none()) -- never insert the pair, closing tags is nvim-ts-autotag's job
				:with_move(cond.none())
				:with_del(cond.none()),
		})
	end,
}
