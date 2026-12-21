-- clear highlight from hlsearch
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- copy filepath
vim.keymap.set('n', '<leader>fya', function()
    vim.fn.setreg('+', vim.fn.expand('%:p'))
end, { desc = 'copy absolute path' })
vim.keymap.set('n', '<leader>fyr', function()
    vim.fn.setreg('+', vim.fn.fnamemodify(vim.fn.expand('%'), ':.'))
end, { desc = 'copy relative path' })
vim.keymap.set('n', '<leader>fyf', function()
    vim.fn.setreg('+', vim.fn.expand('%:t'))
end, { desc = 'copy filename' })
vim.keymap.set('n', '<leader>fyb', function()
    local result = './' .. vim.fn.fnamemodify(vim.fn.expand('%'), ':.') .. ':' .. vim.fn.line('.')
    vim.fn.setreg('+', result)
end, { desc = 'copy relative path with line number' })

-- copy to clipboard
vim.keymap.set('v', '<leader>y', '"+y', { desc = 'copy to clipboard' })

-- quickfix list
vim.keymap.set('n', '<leader>qo', '<cmd>copen<cr>', { desc = 'open quickfix list' })
vim.keymap.set('n', '<leader>qc', '<cmd>cclose<cr>', { desc = 'close quickfix list' })
vim.keymap.set('n', '<A-j>', '<cmd>cnext<cr>', { desc = 'next item' })
vim.keymap.set('n', '<A-k>', '<cmd>cprev<cr>', { desc = 'previous item' })

-- resize window
vim.keymap.set('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'increase window height' })
vim.keymap.set('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'decrease window height' })
vim.keymap.set('n', '<C-Left>', '<cmd>vertical resize -2<cr>', { desc = 'decrease window width' })
vim.keymap.set('n', '<C-Right>', '<cmd>vertical resize +2<cr>', { desc = 'increase window width' })
