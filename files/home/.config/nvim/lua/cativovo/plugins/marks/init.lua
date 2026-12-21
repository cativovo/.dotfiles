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
    add()
    setup()
    set_keymaps()
end

init()
