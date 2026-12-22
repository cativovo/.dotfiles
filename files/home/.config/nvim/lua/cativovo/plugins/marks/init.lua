local function add()
    vim.pack.add({ 'https://github.com/chentoast/marks.nvim' })
end

local function setup()
    require('marks').setup()
end

local function set_keymaps()
    vim.keymap.set('n', '<leader>qm', '<cmd>MarksQFListBuf<cr>', { desc = 'list marks' })
end

local function init()
    vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
        once = true,
        callback = function()
            add()
            setup()
            set_keymaps()
        end,
    })
end

init()
