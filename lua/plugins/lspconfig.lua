return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",						-- lsp reccomendations in autocomplete
        "hrsh7th/cmp-buffer",
        "hrsh7th/nvim-cmp",
		"mfussenegger/nvim-jdtls",
		{ "antosha417/nvim-lsp-file-operations", config = true },	-- rename files and update imports
	},
	config = function()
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
			 "jdtls",
		}

		for _, server in ipairs(lsp_servers) do
			local configuration = {
				capabilities = capabilities,
				on_attach = attach,
			}

			if server == "lua_ls" then
				configuration.init_options = {
					extendedClientCapabilities = {
						classFileContentsSupport = true,
					},
				}
				configuration.settings = {
					Lua = {
						diagnostics = {
							globals = { "vim" }
						}
					}
				}
			elseif server == "jdtls" then
				configuration.cmd_env = { JAVA_HOME = "/usr/lib/jvm/java-25-openjdk-amd64" }
				configuration.settings = {
					java = {
						import = {
							gradle = {
								java = {
									home = "/usr/lib/jvm/java-21-openjdk-amd64",
								},
							},
						},
					},
				}
			end

			vim.lsp.config(server, configuration)
			vim.lsp.enable(server)
		end
	end
}
