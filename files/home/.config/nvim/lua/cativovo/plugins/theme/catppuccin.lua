local function add()
    vim.pack.add({ { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' } })
end

local function setup()
    local opts = {
        flavour = 'mocha', -- latte, frappe, macchiato, mocha
        background = {
            light = 'latte',
            dark = 'mocha',
        },
        float = {
            transparent = true,
        },
        transparent_background = true,
        integrations = {
            fidget = true,
            flash = true,
            gitsigns = true,
            mason = true,
            mini = {
                enabled = true,
                indentscope_color = '',
            },
        },
    }
    require('catppuccin').setup(opts)
end

local function init()
    add()
    setup()
    vim.cmd.colorscheme('catppuccin')
end

init()
