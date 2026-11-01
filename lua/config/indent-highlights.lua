local M = {}

local function highlight(name)
    return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local function blend(foreground, background, amount)
    local result = 0
    for _, shift in ipairs({ 16, 8, 0 }) do
        local scale = 2 ^ shift
        local fg = math.floor(foreground / scale) % 256
        local bg = math.floor(background / scale) % 256
        result = result + math.floor(bg + (fg - bg) * amount + 0.5) * scale
    end
    return result
end

function M.apply()
    local normal = highlight("Normal")
    local background = normal.bg or highlight("NormalFloat").bg
        or (vim.o.background == "light" and 0xf5f5f7 or 0x16171a)
    local foreground = normal.fg or (vim.o.background == "light" and 0x202124 or 0xf2f3f5)
    -- Quiet structural hints, independent of accent/muted colours in any palette.
    local color = blend(foreground, background, 0.14)
    for _, name in ipairs({
        "Whitespace", "SpecialKey", "IblIndent", "IblWhitespace",
        "IndentBlanklineChar", "IndentBlanklineSpaceChar",
        "IndentBlanklineSpaceCharBlankline", "SnacksIndent",
    }) do
        vim.api.nvim_set_hl(0, name, { fg = color, nocombine = true })
    end
    -- Scope/chunk highlight groups are deliberately left to their renderer.
end

function M.setup()
    local group = vim.api.nvim_create_augroup("SubtleIndentGuides", { clear = true })
    vim.api.nvim_create_autocmd("ColorScheme", {
        group = group,
        desc = "Keep inactive indentation subtle across themes and desktop palettes",
        callback = M.apply,
    })
    M.apply()
end

return M
