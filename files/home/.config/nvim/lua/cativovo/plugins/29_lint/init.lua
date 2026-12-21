local function add()
    vim.pack.add({ 'https://github.com/mfussenegger/nvim-lint' })
end

local function setup()
    local lint = require('lint')
    local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })
    vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
        group = lint_augroup,
        callback = function()
            if vim.bo.modifiable then
                lint.try_lint()
            end
        end,
    })
end

local function init()
    add()
    setup()
end

init()
