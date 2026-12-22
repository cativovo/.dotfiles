local function add()
    vim.pack.add({ 'https://github.com/cbochs/grapple.nvim' })
end

local function setup()
    require('grapple').setup()
end

local function set_keymaps()
    vim.keymap.set('n', '<leader>fa', '<cmd>Grapple tag<cr>', { desc = 'tag a file' })
    vim.keymap.set('n', '<leader>fm', '<cmd>Grapple toggle_tags<cr>', { desc = 'toggle tags menu' })
    vim.keymap.set('n', '<leader>fj', '<cmd>Grapple select index=1<cr>', { desc = 'select first tag' })
    vim.keymap.set('n', '<leader>fk', '<cmd>Grapple select index=2<cr>', { desc = 'select second tag' })
    vim.keymap.set('n', '<leader>fl', '<cmd>Grapple select index=3<cr>', { desc = 'select third tag' })
    vim.keymap.set('n', '<leader>f;', '<cmd>Grapple select index=4<cr>', { desc = 'select fourth tag' })
    vim.keymap.set('n', '<leader>fu', '<cmd>Grapple select index=5<cr>', { desc = 'select fifth tag' })
    vim.keymap.set('n', '<leader>fi', '<cmd>Grapple select index=6<cr>', { desc = 'select sixth tag' })
    vim.keymap.set('n', '<leader>fo', '<cmd>Grapple select index=7<cr>', { desc = 'select seventh tag' })
    vim.keymap.set('n', '<leader>fp', '<cmd>Grapple select index=8<cr>', { desc = 'select eighth tag' })
end

local function init()
    vim.schedule(function()
        add()
        setup()
        set_keymaps()
    end)
end

init()
