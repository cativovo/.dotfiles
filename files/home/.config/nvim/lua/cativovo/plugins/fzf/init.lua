local function add()
    vim.pack.add({ 'https://github.com/ibhagwan/fzf-lua' })
end

local function setup()
    local opts = {
        winopts = {
            fullscreen = true,
            border = 'border-top',
            title_pos = 'left',
            title_flags = false,
            preview = {
                vertical = 'up:70%',
                layout = 'vertical',
                border = 'none',
            },
        },
        keymap = {
            fzf = {
                ['ctrl-q'] = 'select-all+accept',
            },
        },
        grep = {
            -- https://github.com/ibhagwan/fzf-lua/blob/66e620a7a724364809e78a1ae4b5bfe73e37df49/doc/fzf-lua.txt#L958
            rg_opts = '--column --line-number --no-heading --color=always --smart-case --max-columns=4096 --glob=!.git/ -e',
            hidden = true,
        },
    }

    local fzf = require('fzf-lua')
    fzf.setup(opts)
    fzf.register_ui_select(function()
        return {
            winopts = {
                border = 'rounded',
                fullscreen = false,
                preview = {
                    border = 'rounded',
                },
            },
        }
    end)
end

local function set_keymaps()
    vim.keymap.set('n', '<leader>sf', '<cmd>FzfLua files<cr>', { desc = 'search files' })
    vim.keymap.set('n', '<leader>sw', '<cmd>FzfLua grep_cword<cr>', { desc = 'grep current word' })
    vim.keymap.set('n', '<leader>sg', '<cmd>FzfLua live_grep<cr>', { desc = 'live grep' })
    vim.keymap.set('n', '<leader>sr', '<cmd>FzfLua resume<cr>', { desc = 'search resume' })
    vim.keymap.set('n', '<leader>sS', '<cmd>FzfLua spell_suggest<cr>', { desc = 'search spelling' })
    vim.keymap.set('n', '<leader><leader>', '<cmd>FzfLua buffers<cr>', { desc = 'find existing buffers' })
    vim.keymap.set('n', '<leader>s.', '<cmd>FzfLua oldfiles cwd_only=true<cr>', { desc = 'search recent files' })
    vim.keymap.set('n', '<leader>/', '<cmd>FzfLua lgrep_curbuf<cr>', { desc = 'live grep in current buffer' })
end

local function init()
    vim.schedule(function()
        add()
        setup()
        set_keymaps()
    end)
end

init()
