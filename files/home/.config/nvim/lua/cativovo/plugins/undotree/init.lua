local function add()
    vim.pack.add({ 'https://github.com/mbbill/undotree' })
end

local function setup()
    vim.g.undotree_CustomUndotreeCmd = 'topleft vertical 30 new'
    vim.g.undotree_CustomDiffpanelCmd = 'botright 10 new'
    vim.g.undotree_SetFocusWhenToggle = 1
    vim.g.undotree_HighlightChangedText = 0
end

local function set_keymaps()
    vim.keymap.set('n', '<leader>u', '<cmd>UndotreeToggle<cr>', { desc = 'toggle undo tree' })
end

local function init()
    vim.api.nvim_create_autocmd({ 'FileType' }, {
        once = true,
        callback = function()
            add()
            setup()
            set_keymaps()
        end,
    })
end

init()
