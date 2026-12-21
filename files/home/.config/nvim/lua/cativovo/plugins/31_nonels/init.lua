local function add()
    vim.pack.add({
        'https://github.com/nvim-lua/plenary.nvim',
        'https://github.com/nvimtools/none-ls.nvim',
    })
end

local function setup()
    local null_ls = require('null-ls')
    local sources = {}
    local config = require('cativovo.plugins.31_nonels.config')
    for _, v in ipairs(config.sources) do
        vim.list_extend(sources, v(null_ls))
    end
    null_ls.setup({
        sources = sources,
    })
end

local function init()
    add()
    setup()
end

init()
