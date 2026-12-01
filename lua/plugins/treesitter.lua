return {
	"nvim-treesitter/nvim-treesitter",
	config = function()
		require("nvim-treesitter.configs").setup({
			ensure_installed = {
				"c",
				"lua",
				"vim",
				"go",
				"javascript",
				"python",
				"java"
			},
			sync_install = true,
			auto_install = true,
			highlight = {
				enable = true
			}
		})
	end
}
