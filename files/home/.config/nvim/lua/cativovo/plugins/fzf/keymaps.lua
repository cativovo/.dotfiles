-- set the keymaps into a specific buffer
return function(buf)
    vim.keymap.set('n', 'gd', '<cmd>FzfLua lsp_definitions<cr>', { desc = 'goto definition', buf = buf })
    vim.keymap.set('n', 'gD', '<cmd>FzfLua lsp_typedefs<cr>', { desc = 'goto type definition', buf = buf })
    vim.keymap.set('n', 'grr', '<cmd>FzfLua lsp_references<cr>', { desc = 'goto references', buf = buf })
    vim.keymap.set('n', 'gO', '<cmd>FzfLua lsp_document_symbols<cr>', { desc = 'document symbols', buf = buf })
    vim.keymap.set('n', '<leader>wO', '<cmd>FzfLua lsp_live_workspace_symbols<cr>', { desc = 'workspace symbols', buf = buf })
    vim.keymap.set('n', '<leader>dd', '<cmd>FzfLua lsp_document_diagnostics<cr>', { desc = 'document diagnostics', buf = buf })
    vim.keymap.set('n', '<leader>wd', '<cmd>FzfLua lsp_workspace_diagnostics<cr>', { desc = 'workspace diagnostics', buf = buf })
end
