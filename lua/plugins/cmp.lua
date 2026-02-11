return {
	"hrsh7th/nvim-cmp",
	event = "InsertEnter",
	dependencies = {
		"hrsh7th/cmp-buffer",		-- autocomplete for text in buffer
		"hrsh7th/cmp-path",		-- autocomplete for filepaths
		"L3MON4D3/LuaSnip",		-- snippet engine
		"saadparwaiz1/cmp_luasnip",	-- autocomplete
		"rafamadriz/friendly-snippets",	-- snippets
        "onsails/lspkind.nvim" -- vs-code like pictograms
	},
	config = function()
		local cmp = require("cmp")
		local luasnip = require("luasnip")
        local lspkind = require("lspkind")

		-- load vscode style snippets from install plugins (e.g. friendly-snippets)
		require("luasnip.loaders.from_vscode").lazy_load()

		cmp.setup({
			completion = {
				completeopt = "menu,menuone,preview,noselect"
			},
			snippet = {	-- configure how nvim-cmp interacts with snippet engine
				expand = function(args)
					luasnip.lsp_expand(args.body)
				end
			},
			mapping = cmp.mapping.preset.insert({
      				['<C-b>'] = cmp.mapping.scroll_docs(-4),
      				['<C-f>'] = cmp.mapping.scroll_docs(4),
      				['<C-Space>'] = cmp.mapping.complete(),
      				['<C-e>'] = cmp.mapping.abort(),
      				['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
    			}),
			sources = cmp.config.sources({
                { name = "nvim_lsp" },
				{ name = "buffer" },	-- text within current buffer
				{ name = "luasnip" },	-- snippets
				{ name = "path" }, 	-- filepath
			}),
            formatting = {
                format = lspkind.cmp_format({
                    maxwidth = 50,
                    ellipsis_char = "...",
                }),
            },
		})
	end
}
