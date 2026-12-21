local function add()
    vim.pack.add({ 'https://github.com/j-hui/fidget.nvim' })
end

local function setup()
    require('fidget').setup({})
end

local function init()
    add()
    setup()
end

init()
