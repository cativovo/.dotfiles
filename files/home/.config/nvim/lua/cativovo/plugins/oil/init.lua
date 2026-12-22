local function add()
    vim.pack.add({ 'https://github.com/stevearc/oil.nvim' })
end

local function setup()
    local opts = {
        -- https://github.com/stevearc/oil.nvim#options
        view_options = {
            -- Show files and directories that start with "."
            show_hidden = true,
        },
        columns = {
            'size',
            'mtime',
            'icon',
        },
        keymaps = {
            ['<C-h>'] = false,
            ['<C-l>'] = false,
            ['<C-s>'] = false,
            ['<C-t>'] = false,
            ['<leader>|'] = 'actions.select_vsplit',
            ['<leader>-'] = 'actions.select_split',
            ['<leader>r'] = 'actions.refresh',
            ['<leader>fya'] = {
                callback = function()
                    local oil = require('oil')
                    local entry = oil.get_entry_on_line(0, vim.fn.line('.'))
                    vim.fn.setreg('+', oil.get_current_dir() .. entry.name)
                end,
                desc = 'Copy absolute path',
                mode = 'n',
            },
            ['<leader>fyr'] = {
                callback = function()
                    local oil = require('oil')
                    local entry = oil.get_entry_on_line(0, vim.fn.line('.'))
                    vim.fn.setreg('+', vim.fn.fnamemodify(oil.get_current_dir() .. entry.name, ':.'))
                end,
                desc = 'Copy relative path',
                mode = 'n',
            },
            ['<leader>fyf'] = {
                callback = function()
                    local oil = require('oil')
                    local entry = oil.get_entry_on_line(0, vim.fn.line('.'))
                    vim.fn.setreg('+', entry.name)
                end,
                desc = 'Copy file/directory name',
                mode = 'n',
            },
        },
    }
    require('oil').setup(opts)
end

local function set_keymaps()
    vim.keymap.set('n', '<leader>e', '<cmd>Oil<cr>', { desc = 'oil' })
end

local function init()
    vim.schedule(function()
        add()
        setup()
        set_keymaps()
    end)
end

init()
