local function add()
    vim.pack.add({ 'https://github.com/j-hui/fidget.nvim' })
end

local function setup()
    require('fidget').setup({})
end

local function init()
    vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
        once = true,
        callback = function()
            add()
            setup()
        end,
    })
end

init()
