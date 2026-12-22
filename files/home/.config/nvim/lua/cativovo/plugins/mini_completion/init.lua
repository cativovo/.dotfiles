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
    vim.api.nvim_create_autocmd({ 'FileType' }, {
        once = true,
        callback = function()
            add()
            setup()
        end,
    })
end

init()
