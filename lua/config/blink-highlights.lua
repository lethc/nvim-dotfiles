-- Colors for the blink.cmp menu, derived from the active colorscheme (re-applied on every
-- ColorScheme event, since :colorscheme clears user-defined highlights; canon-desktop reloads
-- through :colorscheme too, so palette changes from the desktop are picked up as well).
--   * UI chrome (borders, scrollbar, matched characters, selected row) uses the theme's own UI
--     colors: FloatBorder, PmenuSel (the accent) and Comment
--   * each completion kind (Function, Variable, Keyword...) borrows the color the theme uses for
--     the matching syntax group, softened toward the theme's muted text color so the menu is not
--     louder than the rest of the UI
-- Nothing here is a hardcoded color: swap the colorscheme and the menu follows.
local M = {}

local function get(name)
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

-- WCAG-style contrast ratio, used to avoid accent colors that vanish on the menu background.
local function luminance(color)
	local function channel(value)
		value = value / 255
		return value <= 0.03928 and value / 12.92 or ((value + 0.055) / 1.055) ^ 2.4
	end
	return 0.2126 * channel(math.floor(color / 65536) % 256)
		+ 0.7152 * channel(math.floor(color / 256) % 256)
		+ 0.0722 * channel(color % 256)
end

local function contrast(a, b)
	local la, lb = luminance(a), luminance(b)
	if la < lb then
		la, lb = lb, la
	end
	return (la + 0.05) / (lb + 0.05)
end

-- How far kind colors are pulled toward the theme's muted text color (0 = raw syntax color).
local SOFTEN = 0.35

-- Completion kind -> syntax groups to borrow the color from (first one with a distinct color wins).
local KIND_GROUPS = {
	Text = { "String", "@string" },
	Method = { "@function.method", "Function" },
	Function = { "Function", "@function" },
	Constructor = { "@constructor", "Type" },
	Field = { "@variable.member", "@property", "Identifier" },
	Variable = { "@variable", "Identifier", "Constant" },
	Class = { "Type", "@type" },
	Interface = { "Type", "@type" },
	Module = { "@module", "Include", "PreProc" },
	Property = { "@property", "@variable.member", "Identifier" },
	Unit = { "Number", "Constant" },
	Value = { "Number", "Constant" },
	Enum = { "Type", "Structure" },
	Keyword = { "Keyword", "@keyword" },
	Snippet = { "String", "Special" },
	Color = { "Special", "Constant" },
	File = { "Directory", "Special" },
	Reference = { "Special", "Identifier" },
	Folder = { "Directory", "Special" },
	EnumMember = { "Constant", "@constant" },
	Constant = { "Constant", "@constant" },
	Struct = { "Structure", "Type" },
	Event = { "Special", "Statement" },
	Operator = { "Operator", "@operator" },
	TypeParameter = { "@type", "Type", "Special" },
}

function M.apply()
	local normal = get("Normal")
	local comment = get("Comment")
	local menu_bg = get("Pmenu").bg or get("NormalFloat").bg or normal.bg
	local muted = comment.fg or normal.fg
	local fallback = get("Special").fg or normal.fg

	-- A color counts as "distinct" when it is neither the plain text color nor the comment color.
	local function distinct(fg)
		return fg and fg ~= normal.fg and fg ~= comment.fg
	end
	local function soften(fg)
		if fg and muted then
			return blend(muted, fg, SOFTEN)
		end
		return fg
	end

	for kind, groups in pairs(KIND_GROUPS) do
		local fg
		for _, group in ipairs(groups) do
			local candidate = get(group).fg
			if distinct(candidate) then
				fg = candidate
				break
			end
		end
		vim.api.nvim_set_hl(0, "BlinkCmpKind" .. kind, { fg = soften(fg or fallback) })
	end
	vim.api.nvim_set_hl(0, "BlinkCmpKind", { fg = soften(fallback) })

	-- The theme's own UI colors: accent = selection color of the popup menu, border = float border.
	-- The accent must stay readable as text on the menu: some themes use a subtle dark PmenuSel,
	-- so fall back through other accent-like groups until one has enough contrast.
	local accent
	for _, candidate in ipairs({ get("PmenuSel").bg, get("Title").fg, get("Function").fg, get("Special").fg }) do
		if candidate and (not menu_bg or contrast(candidate, menu_bg) >= 3) then
			accent = candidate
			break
		end
	end
	accent = accent or fallback
	local border = get("FloatBorder").fg or get("WinSeparator").fg or muted or accent

	-- Characters of the label that matched what you typed
	vim.api.nvim_set_hl(0, "BlinkCmpLabelMatch", { fg = accent, bold = true })
	-- Secondary text: descriptions, details and the source name
	local dim = muted or normal.fg
	vim.api.nvim_set_hl(0, "BlinkCmpLabelDescription", { fg = dim })
	vim.api.nvim_set_hl(0, "BlinkCmpLabelDetail", { fg = dim })
	vim.api.nvim_set_hl(0, "BlinkCmpSource", { fg = dim })

	-- Borders and scrollbar use the theme's border color, not a syntax color
	vim.api.nvim_set_hl(0, "BlinkCmpMenuBorder", { fg = border, bg = menu_bg })
	vim.api.nvim_set_hl(0, "BlinkCmpDocBorder", { fg = border, bg = get("NormalFloat").bg })
	vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelpBorder", { fg = border, bg = get("NormalFloat").bg })
	vim.api.nvim_set_hl(0, "BlinkCmpScrollBarThumb", { bg = border })

	-- Selected row: a tint of the theme's own selection color. A solid PmenuSel would swallow the
	-- colored icons (same hue on same background), so the row is tinted instead of filled.
	local sel = get("PmenuSel")
	if sel.bg and menu_bg then
		vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection", { bg = blend(sel.bg, menu_bg, 0.3) })
	else
		vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection", { link = "PmenuSel" })
	end
end

function M.setup()
	vim.api.nvim_create_autocmd("ColorScheme", {
		group = vim.api.nvim_create_augroup("BlinkMenuColors", { clear = true }),
		desc = "Derive the blink.cmp menu colors from the colorscheme",
		callback = M.apply,
	})
	M.apply()
end

return M
