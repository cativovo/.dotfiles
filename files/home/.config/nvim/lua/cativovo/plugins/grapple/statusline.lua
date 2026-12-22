local keymap = {
    ['1'] = 'j',
    ['2'] = 'k',
    ['3'] = 'l',
    ['4'] = ';',
    ['5'] = 'u',
    ['6'] = 'i',
    ['7'] = 'o',
    ['8'] = 'p',
}

return function()
    local ok, grapple = pcall(require, 'grapple')
    if not ok then
        return ''
    end

    local app = grapple.app()
    local tags, err = grapple.tags()
    if not tags then
        return err
    end

    local current = grapple.find({ buffer = 0 })

    local quick_select = app.settings:quick_select()
    local output = {}

    for i, tag in ipairs(tags) do
        local tag_str = tag.name and tag.name or quick_select[i] and quick_select[i] or i
        local tag_fmt = ' %s '
        if current and current.path == tag.path then
            tag_fmt = '[%s]'
        end

        table.insert(output, string.format(tag_fmt, keymap[tag_str]))
    end

    local statusline = table.concat(output)
    statusline = string.format('%s %s', '󰛢', statusline)

    return statusline
end
