return {
	"williamboman/mason.nvim",
	dependencies = {
		"williamboman/mason-lspconfig.nvim"
	},
	config = function()
		local mason = require("mason")
		local mason_lspconfig = require("mason-lspconfig")

		mason.setup({
			ui = {
        			icons = {
        		    	package_installed = "✓",
        		   		package_pending = "➜",
        		   		package_uninstalled = "✗"
        			}
    			}
		})
		mason_lspconfig.setup({
			ensure_installed = {
				"ts_ls",			-- TypeScript / JavaScript
				"html",				-- HTML
				"emmet_ls",			-- Emmet snippets
				"cssls",			-- CSS
				"lua_ls",			-- Lua
				-- "pylsp",			-- Python
				"gopls",			-- Go
				-- throwing error right now... "java_language_server",		-- Java
			},
			automatic_enable = false, -- prevents Mason from attatching LSPs
			automatic_installation = true
		})
	end
}
