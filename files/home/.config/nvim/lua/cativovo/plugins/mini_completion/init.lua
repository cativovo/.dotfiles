local function add()
    vim.pack.add({ 'https://github.com/nvim-mini/mini.completion' })
end

local function setup()
    local opts = {
        window = {
            info = { height = 25, width = 80 },
            signature = { height = 25, width = 80 },
        },
    }
    require('mini.completion').setup(opts)
    vim.opt.completeopt = 'menuone,noselect,fuzzy'
end

local function init()
    add()
    setup()
end

init()
