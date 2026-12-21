local function add()
    require('nvim-treesitter').install({ 'go', 'gomod', 'gowork', 'gosum' })

    local servers = {
        gopls = {
            settings = {
                gopls = {
                    gofumpt = true,
                    codelenses = {
                        gc_details = false,
                        generate = true,
                        regenerate_cgo = true,
                        run_govulncheck = true,
                        test = true,
                        tidy = true,
                        upgrade_dependency = true,
                        vendor = true,
                    },
                    hints = {
                        assignVariableTypes = true,
                        compositeLiteralFields = true,
                        compositeLiteralTypes = true,
                        constantValues = true,
                        functionTypeParameters = true,
                        parameterNames = true,
                        rangeVariableTypes = true,
                    },
                    analyses = {
                        nilness = true,
                        unusedparams = true,
                        unusedwrite = true,
                        useany = true,
                    },
                    usePlaceholders = true,
                    completeUnimported = true,
                    directoryFilters = { '-.git', '-.vscode', '-.idea', '-.vscode-test', '-node_modules' },
                    semanticTokens = true,
                },
            },
        },
        goimports = { IS_LSP = false },
        gofumpt = { IS_LSP = false },
        gomodifytags = { IS_LSP = false },
        impl = { IS_LSP = false },
        ['golangci-lint'] = { IS_LSP = false },
    }
    require('cativovo.plugins.30_lsp.server').install(servers)
end

local function setup()
    require('cativovo.plugins.conform.formatters').add_formatter({ go = { 'goimports', 'gofumpt' } })
    require('lint').linters_by_ft = {
        go = { 'golangcilint' },
    }
    local null_ls_config = require('cativovo.plugins.31_nonels.config')
    null_ls_config.add_source(function(null_ls)
        return {
            null_ls.builtins.code_actions.gomodifytags,
            null_ls.builtins.code_actions.impl,
        }
    end)
end

local function init()
    add()
    setup()
end

init()
