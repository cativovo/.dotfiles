local M = { sources = {} }

M.add_source = function(ft)
    vim.list_extend(M.sources, { ft })
end

return M
