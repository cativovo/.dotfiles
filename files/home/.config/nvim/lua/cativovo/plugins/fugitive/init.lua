local function add()
    vim.pack.add({ 'https://github.com/tpope/vim-fugitive' })
end

local function set_keymaps()
    vim.keymap.set('n', '<leader>gf', '<cmd>Git<cr>', { desc = 'fugitive' })
end

local function init()
    vim.schedule(function()
        add()
        set_keymaps()
    end)
end

init()
