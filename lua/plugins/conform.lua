return {
    "stevearc/conform.nvim",
    event = {
        "BufReadPre",
        "BufNewFile"
    },
    config = function()
        local conform = require("conform")
        
        conform.setup({
            formatters_by_ft = {
                javascript = { "prettierd", "prettier" },
                typescript = { "prettierd", "prettier" },
                javascriptreact = { "prettierd", "prettier" },
                typescriptreact = { "prettierd", "prettier" },
            },
        })

        vim.keymap.set({ "n", "v" }, "<leader>F", function()
            conform.format({
                lsp_fallback = true,
                async = false,
                timeout_ms = 500,
            })
        end, { desc = "Format file or range (in visual)" })
    end,
}
