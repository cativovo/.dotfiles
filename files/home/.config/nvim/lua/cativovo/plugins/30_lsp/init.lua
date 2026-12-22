local function add()
    vim.pack.add({
        'https://github.com/neovim/nvim-lspconfig',
        'https://github.com/mason-org/mason.nvim',
        'https://github.com/mason-org/mason-lspconfig.nvim',
    })
end

local function set_keymaps(buf)
    require('cativovo.plugins.fzf.keymaps')(buf)

    vim.keymap.set('n', '<leader>th', function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
    end, { desc = 'toggle inlay hints', buf = buf })
    vim.keymap.set('n', '<leader>dl', vim.diagnostic.open_float, { desc = 'line diagnostics', buf = buf })

    local diagnostic_goto = function(next, severity)
        severity = severity and vim.diagnostic.severity[severity] or nil
        return function()
            local count = 1
            if not next then
                count = -1
            end
            vim.diagnostic.jump({ severity = severity, count = count })
        end
    end

    vim.keymap.set('n', ']H', diagnostic_goto(true, 'HINT'), { desc = 'next warning', buf = buf })
    vim.keymap.set('n', '[H', diagnostic_goto(false, 'HINT'), { desc = 'prev warning', buf = buf })
    vim.keymap.set('n', ']w', diagnostic_goto(true, 'WARN'), { desc = 'next warning', buf = buf })
    vim.keymap.set('n', '[w', diagnostic_goto(false, 'WARN'), { desc = 'prev warning', buf = buf })
    vim.keymap.set('n', ']e', diagnostic_goto(true, 'ERROR'), { desc = 'next error', buf = buf })
    vim.keymap.set('n', '[e', diagnostic_goto(false, 'ERROR'), { desc = 'prev error', buf = buf })
end

local function create_hl(buf)
    local highlight_augroup = vim.api.nvim_create_augroup('lsp-highlight', { clear = false })
    vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        buffer = buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.document_highlight,
    })

    vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        buffer = buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.clear_references,
    })

    vim.api.nvim_create_autocmd('LspDetach', {
        group = vim.api.nvim_create_augroup('lsp-highlight-cleanup', { clear = true }),
        callback = function(event)
            vim.lsp.buf.clear_references()
            vim.api.nvim_clear_autocmds({ group = 'lsp-highlight', buffer = event.buf })
        end,
    })
end

local function setup()
    require('mason').setup({
        install_root_dir = require('cativovo.plugins.30_lsp.config').mason.install_root_dir,
    })
    require('mason-lspconfig').setup({ automatic_enable = false })
    require('cativovo.plugins.30_lsp.server').on_attach(function(client, buf)
        set_keymaps(buf)

        if client and client.server_capabilities.documentHighlightProvider then
            create_hl(buf)
        end

        -- ignore fugitive buffer
        local path = vim.fn.expand('%:p')
        if string.find(path, 'fugitive:') then
            vim.lsp.buf_detach_client(buf, client.id)
        end
    end, 'general-keymaps')

    local diagnostics = {
        underline = true,
        update_in_insert = false,
        virtual_text = {
            source = 'if_many',
            prefix = '',
        },
        severity_sort = true,
        signs = false,
        float = { border = 'rounded' },
    }
    vim.diagnostic.config(diagnostics)
end

local function init()
    vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
        once = true,
        callback = function()
            add()
            setup()
            require('cativovo.plugins.30_lsp.go')
            require('cativovo.plugins.30_lsp.lua')
        end,
    })
end

init()
