local function add()
    vim.pack.add({ 'https://github.com/nvim-mini/mini.input' })
end

local function setup()
    local opts = { scope = 'cursor' }
    require('mini.input').setup(opts)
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
