-- some directory names starts with n_ to ensure it's loaded first

local names = {}
local plugins_dir = vim.fs.joinpath(vim.fn.stdpath('config'), 'lua', 'cativovo', 'plugins')
for name, type in vim.fs.dir(plugins_dir, { follow = true }) do
    if type == 'directory' then
        table.insert(names, name)
    end
end

table.sort(names)

for _, name in ipairs(names) do
    require('cativovo.plugins.' .. name)
end
