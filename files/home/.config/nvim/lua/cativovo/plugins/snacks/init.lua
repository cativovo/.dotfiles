local function add()
    vim.pack.add({ 'https://github.com/folke/snacks.nvim' })
end

local function setup()
    local opts = {
        input = { enabled = true },
        styles = {
            input = {
                relative = 'cursor',
                row = -3, -- float above the cursor; use 1 to put it below
                col = 0,
                width = 40,
                title_pos = 'left',
                border = 'rounded',
                on_win = function(self)
                    -- https://github.com/folke/snacks.nvim/discussions/2953#discussioncomment-18389734
                    -- start in normal mode
                    vim.schedule(function()
                        if not self:valid() then
                            return
                        end
                        vim.cmd('stopinsert')
                        vim.api.nvim_win_set_cursor(self.win, { 1, 0 })
                    end)
                end,
            },
        },
    }
    require('snacks').setup(opts)
end

local function init()
    vim.schedule(function()
        add()
        setup()
    end)
end

init()
