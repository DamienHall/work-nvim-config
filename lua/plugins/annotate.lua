return {
	"winter-again/annotate.nvim",
	dependencies = { "kkharji/sqlite.lua" },
	config = function()
		require("annotate").setup({
			db_uri = vim.fn.stdpath("data") .. "/annotations.sqlite",
			annot_sign = '*',
			annot_sign_hl = "Comment",
			annot_sign_hl_current = "FloatBorder",
			annot_win_width = 200,
			annot_win_padding = 2,
		})
	end,
}
