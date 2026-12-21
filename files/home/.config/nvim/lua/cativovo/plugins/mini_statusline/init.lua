local function add()
    vim.pack.add({ 'https://github.com/nvim-mini/mini.statusline' })
end

local function setup()
    local ministatusline = require('mini.statusline')

    local function section_location(args)
        -- Use virtual column number to allow update when past last column
        if ministatusline.is_truncated(args.trunc_width) then
            return '%l/%2v'
        end

        -- Use `virtcol()` to correctly handle multi-byte characters
        return '%l/%L:%2v/%-2{virtcol("$") - 1}'
    end

    local function content()
        local mode, mode_hl = ministatusline.section_mode({ trunc_width = 120 })
        local git = ministatusline.section_git({ trunc_width = 40 })
        local diff = ministatusline.section_diff({ trunc_width = 75 })
        local diagnostics = ministatusline.section_diagnostics({ trunc_width = 75 })
        local lsp = ministatusline.section_lsp({ trunc_width = 75 })
        local filename = ministatusline.section_filename({ trunc_width = 140 })
        local fileinfo = ministatusline.section_fileinfo({ trunc_width = 120 })
        local search = ministatusline.section_searchcount({ trunc_width = 75 })
        local location = section_location({ trunc_width = 75 })
        local grapple = require('cativovo.plugins.grapple.statusline')()

        return ministatusline.combine_groups({
            { hl = mode_hl, strings = { git } },
            { hl = 'NORMAL guifg=NONE guibg=NONE', strings = { diff, diagnostics, lsp, grapple } },
            '%<', -- Mark general truncate point
            { hl = 'NORMAL guifg=NONE guibg=NONE', strings = { filename } },
            '%=', -- End left alignment
            { hl = 'NORMAL guifg=NONE guibg=NONE', strings = { fileinfo } },
            { hl = mode_hl, strings = { search, location } },
        })
    end

    local opts = {
        content = {
            -- Content for active window
            active = content,
            -- Content for inactive window(s)
            inactive = content,
        },
    }
    ministatusline.setup(opts)
end

local function init()
    vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
        once = true,
        callback = function()
            add()
            setup()
        end,
    })
end

init()
