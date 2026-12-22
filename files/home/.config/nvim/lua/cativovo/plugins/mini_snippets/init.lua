local function add()
    vim.pack.add({
        'https://github.com/rafamadriz/friendly-snippets',
        'https://github.com/nvim-mini/mini.snippets',
    })
end

local function setup()
    local minisnippets = require('mini.snippets')
    local opts = {
        mappings = {
            expand = '<C-j>',
            jump_next = '<Right>',
            jump_prev = '<Left>',
            stop = '<C-c>',
        },
        snippets = {
            minisnippets.gen_loader.from_lang(),
        },
    }
    minisnippets.setup(opts)
    MiniSnippets.start_lsp_server()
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
