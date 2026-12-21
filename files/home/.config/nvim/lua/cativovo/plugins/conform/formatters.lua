local M = { formatters = {} }

M.add_formatter = function(formatters)
    for k, v in pairs(formatters) do
        M.formatters[k] = v
    end
end

return M
