-- Run from this repository: nvim --headless -u NONE -i NONE -l tests/indent-highlights.lua
vim.opt.rtp:prepend(vim.fn.getcwd())
local guides = require("config.indent-highlights")
guides.setup()
for _, palette in ipairs({
    { bg = 0x23252e, fg = 0xeeeeec },
    { bg = 0x101c24, fg = 0xe3edf0 },
    { bg = 0xffffff, fg = 0x333842 },
    { bg = 0xf5eff4, fg = 0x332536 },
    { bg = 0x000000, fg = 0xffffff },
}) do
    vim.api.nvim_set_hl(0, "Normal", palette)
    vim.api.nvim_set_hl(0, "Whitespace", { fg = palette.fg })
    vim.api.nvim_set_hl(0, "SnacksIndentScope", { fg = 0x806d9c })
    vim.api.nvim_exec_autocmds("ColorScheme", { pattern = "new-palette" })
    local guide = vim.api.nvim_get_hl(0, { name = "Whitespace", link = false })
    assert(guide.fg ~= palette.fg and guide.bg == nil)
    for _, shift in ipairs({ 16, 8, 0 }) do
        local scale = 2 ^ shift
        local bg = math.floor(palette.bg / scale) % 256
        local fg = math.floor(palette.fg / scale) % 256
        local actual = math.floor(guide.fg / scale) % 256
        assert(math.abs(actual - bg) <= math.abs(fg - bg) * 0.14 + 1)
    end
    assert(vim.api.nvim_get_hl(0, { name = "SpecialKey", link = false }).fg == guide.fg)
    assert(vim.api.nvim_get_hl(0, { name = "SnacksIndentScope", link = false }).fg == 0x806d9c)
end
print("PASS: inactive guides stay subtle in light, dark and future palettes; scope preserved")
