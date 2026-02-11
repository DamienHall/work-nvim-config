return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",						-- lsp reccomendations in autocomplete
        "hrsh7th/cmp-buffer",
        "hrsh7th/nvim-cmp",
		{ "antosha417/nvim-lsp-file-operations", config = true },	-- rename files and update imports
	},
	config = function()
		local lspconfig = require("lspconfig")
		local cmp_nvim_lsp = require("cmp_nvim_lsp")
		local opts = { noremap = true, silent = true }
		local keymap = vim.keymap
		local attach = function(client, bufnr)
            -- disable diagnostics so that we can use nvim-lint diagnostics instead
            client.server_capabilities.diagnosticProvider = nil
			opts.buffer = bufnr

			-- set keybinds
			opts.desc = "Show LSP references"
			keymap.set("n", "<leader>sr", "<cmd>Telescope lsp_references<CR>", opts)

			opts.desc = "Show LSP definitions"
			keymap.set("n", "<leader>sd", "<cmd>Telescope lsp_definitions<CR>", opts)

			opts.desc = "Show LSP implementations"
			keymap.set("n", "<leader>si", "<cmd>Telescope lsp_implementations<CR>", opts)

			opts.desc = "Smart rename"
			keymap.set("n", "<leader>r", vim.lsp.buf.rename, opts)

			opts.desc = "Show diagnostics"
			keymap.set("n", "<leader>ld", vim.diagnostic.open_float, opts)
		end

		local capabilities = cmp_nvim_lsp.default_capabilities()
		local lsp_servers = {
			"ts_ls",
			"html",
			"cssls",
			"lua_ls",
			"pylsp",
			"gopls",
			 "java_language_server",
		}

		for _, server in ipairs(lsp_servers) do
			local configuration = {
				capabilities = capabilities,
				on_attach = attach,
			}

			if server == "lua_ls" then
				configuration.settings = {
					Lua = {
						diagnostics = {
							globals = { "vim" }
						}
					}
				}
			end

			lspconfig[server].setup(configuration)
		end
	end
}
