-- the directory name starts with _ to ensure it's loaded first

local function add()
    vim.pack.add({ 'https://github.com/nvim-mini/mini.icons' })
end

local function setup()
    local miniicons = require('mini.icons')

    local icons = require('cativovo.config.icons').kinds
    local lsp = {}
    for name, icon in pairs(icons) do
        lsp[name:lower()] = { glyph = vim.trim(icon) }
    end
    local opts = { lsp = lsp }
    miniicons.setup(opts)
    miniicons.mock_nvim_web_devicons()
    miniicons.tweak_lsp_kind()
end

local function init()
    add()
    setup()
end

init()
