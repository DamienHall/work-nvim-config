local keymap = vim.keymap
local option = vim.opt
vim.depreciate = function() end

require("config.lazy")

-- Plugin Imports
local oil = require("oil")
local telescope = require("telescope.builtin")
local annotate = require("annotate")

-- Customize Options
option.relativenumber = true
option.cursorline = true
option.number = true
option.termguicolors = true
option.tabstop = 2
option.expandtab = false
option.softtabstop = 2
option.shiftwidth = 2

-- Descriptive Diagnostics
vim.diagnostic.config({
virtual_text = {
    source = true,
    format = function(diagnostic)
        if diagnostic.user_data and diagnostic.user_data.code then
            return string.format('%s %s', diagnostic.user_data.code, diagnostic.message)
        else
            return diagnostic.message
        end
    end,
},
signs = true,
float = {
    header = 'Diagnostics',
    source = true,
    border = 'rounded',
},})

vim.diagnostic.config({virtual_text = false})

-- Fancy Folds
option.foldenable = true
option.foldmethod = "expr"
option.foldexpr = "v:lua.vim.treesitter.foldexpr()"
option.foldlevel = 1000

-- Custom Keymaps
keymap.set("n", "<leader>o", oil.open_float)
keymap.set("n", "<leader>ff", telescope.find_files)
keymap.set("n", "<leader>fg", telescope.live_grep)
keymap.set("v", "<leader>y", '"+y', { noremap = true })
keymap.set("n", "<leader>a", annotate.create_annotation, { noremap = true })
keymap.set("n", "<leader>da", annotate.delete_annotation, { noremap = true })
