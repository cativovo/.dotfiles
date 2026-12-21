local function add()
    vim.pack.add({
        'https://github.com/nvim-treesitter/nvim-treesitter',
        'https://github.com/nvim-treesitter/nvim-treesitter-context',
        'https://github.com/nvim-treesitter/nvim-treesitter-textobjects',
        'https://github.com/JoosepAlviste/nvim-ts-context-commentstring',
    })
end

local function setup()
    local ts_opts = {
        highlight = { enable = true },
        indent = { enable = true },
    }
    require('nvim-treesitter').setup(ts_opts)
    vim.api.nvim_create_autocmd('PackChanged', {
        callback = function(ev)
            local name, kind = ev.data.spec.name, ev.data.kind
            if name == 'nvim-treesitter' and kind == 'update' then
                if not ev.data.active then
                    vim.cmd.packadd('nvim-treesitter')
                end
                vim.cmd('TSUpdate')
            end
        end,
    })

    local ts_ctx_opts = { enable = true, max_lines = 6 }
    require('treesitter-context').setup(ts_ctx_opts)
    local hi = { sp = 'Grey', underline = true }
    vim.api.nvim_set_hl(0, 'TreesitterContextBottom', hi)
    vim.api.nvim_set_hl(0, 'TreesitterContextLineNumberBottom', hi)

    local ts_to_opts = {
        select = {
            lookahead = true,
            selection_modes = {
                ['@parameter.outer'] = 'v', -- charwise
                ['@function.outer'] = 'V', -- linewise
                ['@class.outer'] = '<c-v>', -- blockwise
            },
        },
        move = {
            set_jumps = true,
        },
    }
    require('nvim-treesitter-textobjects').setup(ts_to_opts)

    local ts_ctx_comment_opts = { enable_autocmd = false }
    require('ts_context_commentstring').setup(ts_ctx_comment_opts)
    vim.schedule(function()
        local get_option = vim.filetype.get_option
        ---@diagnostic disable-next-line: duplicate-set-field
        vim.filetype.get_option = function(filetype, option)
            return option == 'commentstring' and require('ts_context_commentstring.internal').calculate_commentstring() or get_option(filetype, option)
        end
    end)
end

local function set_keymaps()
    local select = require('nvim-treesitter-textobjects.select')
    vim.keymap.set({ 'x', 'o' }, 'af', function()
        select.select_textobject('@function.outer', 'textobjects')
    end)
    vim.keymap.set({ 'x', 'o' }, 'if', function()
        select.select_textobject('@function.inner', 'textobjects')
    end)
    vim.keymap.set({ 'x', 'o' }, 'ac', function()
        select.select_textobject('@class.outer', 'textobjects')
    end)
    vim.keymap.set({ 'x', 'o' }, 'ic', function()
        select.select_textobject('@class.inner', 'textobjects')
    end)
    vim.keymap.set({ 'x', 'o' }, 'as', function()
        select.select_textobject('@local.scope', 'locals')
    end)

    local move = require('nvim-treesitter-textobjects.move')

    vim.keymap.set({ 'n', 'x', 'o' }, ']f', function()
        move.goto_next_start('@function.outer', 'textobjects')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[f', function()
        move.goto_previous_start('@function.outer', 'textobjects')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, ']F', function()
        move.goto_next_end('@function.outer', 'textobjects')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[F', function()
        move.goto_previous_end('@function.outer', 'textobjects')
    end)

    vim.keymap.set({ 'n', 'x', 'o' }, ']c', function()
        move.goto_next_start('@class.outer', 'textobjects')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[c', function()
        move.goto_previous_start('@class.outer', 'textobjects')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, ']C', function()
        move.goto_next_end('@class.outer', 'textobjects')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[C', function()
        move.goto_previous_end('@class.outer', 'textobjects')
    end)

    vim.keymap.set({ 'n', 'x', 'o' }, ']l', function()
        move.goto_next_start({ '@loop.inner', '@loop.outer' }, 'textobjects')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[l', function()
        move.goto_previous_start({ '@loop.inner', '@loop.outer' }, 'textobjects')
    end)

    vim.keymap.set({ 'n', 'x', 'o' }, ']s', function()
        move.goto_next_start('@local.scope', 'locals')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[s', function()
        move.goto_next_end('@local.scope', 'locals')
    end)

    vim.keymap.set({ 'n', 'x', 'o' }, ']z', function()
        move.goto_next_start('@fold', 'folds')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[z', function()
        move.goto_next_end('@fold', 'folds')
    end)

    vim.keymap.set({ 'n', 'x', 'o' }, ']i', function()
        move.goto_next('@conditional.outer', 'textobjects')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[i', function()
        move.goto_previous('@conditional.outer', 'textobjects')
    end)
end

local function init()
    add()
    setup()
    set_keymaps()
end

init()
