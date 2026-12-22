local function add()
    vim.pack.add({ 'https://github.com/folke/flash.nvim' })
end

local function setup()
    local flash = require('flash')
    local opts = {
        modes = {
            search = {
                highlight = {
                    backdrop = true,
                },
            },
            char = {
                enabled = false,
            },
        },
    }
    flash.setup(opts)
    return flash
end

local function set_keymaps(flash)
    vim.keymap.set({ 'n', 'x', 'o' }, 's', function()
        flash.jump()
    end, { desc = 'flash' })
    vim.keymap.set({ 'n', 'x', 'o' }, '<leader>S', function()
        flash.treesitter()
    end, { desc = 'flash' })
    vim.keymap.set({ 'o' }, 'r', function()
        flash.remote()
    end, { desc = 'remote flash' })
    vim.keymap.set({ 'o', 'x' }, 'r', function()
        flash.treesitter_search()
    end, { desc = 'treesitter search' })
    vim.keymap.set({ 'c' }, '<c-s>', function()
        flash.toggle()
    end, { desc = 'toggle flash search' })
end

local function init()
    vim.api.nvim_create_autocmd({ 'FileType' }, {
        once = true,
        callback = function()
            add()
            local flash = setup()
            set_keymaps(flash)
        end,
    })
end

init()
