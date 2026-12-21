local function add()
    vim.pack.add({ 'https://github.com/stevearc/conform.nvim' })
end

local autoformat = true

local function setup()
    local opts = {
        formatters_by_ft = require('cativovo.plugins.conform.formatters').formatters,
        notify_on_error = true,
        format_on_save = function()
            if not autoformat then
                return
            end

            return {
                timeout_ms = 3000,
            }
        end,
    }
    require('conform').setup(opts)
end

local function set_keymaps()
    vim.keymap.set('n', '<leader>tf', function()
        autoformat = not autoformat
        local status = 'off'
        if autoformat then
            status = 'on'
        end
        vim.notify('autoformat: ' .. status)
    end, { desc = 'tag a file' })
    vim.keymap.set('n', '<leader>fb', function()
        require('conform').format({ async = true, lsp_fallback = true })
    end, { desc = 'tag a file' })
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
