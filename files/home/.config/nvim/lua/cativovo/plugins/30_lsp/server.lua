local M = {}

M.install = function(servers)
    for k, v in pairs(servers) do
        local dir = vim.fs.joinpath(require('cativovo.plugins.30_lsp.config').mason.install_root_dir, 'packages', k)
        if vim.fn.isdirectory(dir) ~= 1 then
            vim.cmd('MasonInstall ' .. k)
        end

        if v.IS_LSP == nil or v.IS_LSP then
            local name = v.LSP_NAME or k
            vim.lsp.config(name, v)
            vim.lsp.enable(name)
        end
    end
end

--  This function gets run when an LSP attaches to a particular buffer.
--    That is to say, every time a new file is opened that is associated with
--    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
--    function will be executed to configure the current buffer
-- https://github.com/LazyVim/LazyVim/blob/d19a0041362f0a862b1bef995844ca07bbae6caf/lua/lazyvim/util/lsp.lua#L25
M.on_attach = function(on_attach, id)
    return vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('lsp-attach-' .. id, { clear = true }),
        callback = function(args)
            local buffer = args.buf ---@type number
            local client = vim.lsp.get_client_by_id(args.data.client_id)
            if client then
                return on_attach(client, buffer)
            end
        end,
    })
end

return M
