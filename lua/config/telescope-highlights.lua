-- Gives Telescope its own background so the picker stands out from the editor in every
-- colorscheme. The shades come from the theme itself (the Normal background tinted with the
-- theme's accent color) and are re-applied on every ColorScheme event, since :colorscheme clears them.
local M = {}

-- How far each surface is pulled from the editor background toward the accent color (0..1).
-- Raise PANEL (and the other two with it) if the picker still looks too close to the editor.
local PANEL = 0.12 -- results and preview
local PROMPT = 0.18
local SELECTION = 0.28

-- Where to look for the accent, in order. Grayish candidates (see MIN_CHROMA) are skipped.
local ACCENTS = { { "PmenuSel", "bg" }, { "Title", "fg" }, { "Function", "fg" } }
local MIN_CHROMA = 40

-- Transparent themes have no Normal background and the terminal color is unknown.
local TRANSPARENT_BASE = { dark = 0x181818, light = 0xf4f4f4 }

local GROUPS = {
	TelescopeNormal = "panel",
	TelescopeResultsNormal = "panel",
	TelescopePreviewNormal = "panel",
	TelescopeBorder = "panel",
	TelescopeResultsBorder = "panel",
	TelescopePreviewBorder = "panel",
	TelescopeTitle = "panel",
	TelescopeResultsTitle = "panel",
	TelescopePreviewTitle = "panel",
	TelescopePromptNormal = "prompt",
	TelescopePromptBorder = "prompt",
	TelescopePromptTitle = "prompt",
	TelescopePromptPrefix = "prompt",
	TelescopePromptCounter = "prompt",
	TelescopeSelection = "selection",
	TelescopeSelectionCaret = "selection",
}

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

-- The theme's accent color, or `fallback` when none of the candidates has a real hue.
local function accent(fallback)
	for _, candidate in ipairs(ACCENTS) do
		local color = get(candidate[1])[candidate[2]]
		if color then
			local r, g, b = math.floor(color / 65536), math.floor(color / 256) % 256, color % 256
			if math.max(r, g, b) - math.min(r, g, b) >= MIN_CHROMA then
				return color
			end
		end
	end
	return fallback
end

function M.apply()
	local normal = get("Normal")
	local light = vim.o.background == "light"
	local base = normal.bg or TRANSPARENT_BASE[light and "light" or "dark"]
	local text = normal.fg or (light and 0x000000 or 0xffffff)
	local tint = accent(text)
	local shades = {
		panel = blend(tint, base, PANEL),
		prompt = blend(tint, base, PROMPT),
		selection = blend(tint, base, SELECTION),
	}

	-- Read everything before writing: most of these groups link to each other.
	local current = {}
	for name in pairs(GROUPS) do
		current[name] = get(name)
	end
	local old_bg = current.TelescopeNormal.bg or normal.bg

	for name, surface in pairs(GROUPS) do
		local hl = current[name]
		-- A title with its own color (e.g. a red "Find Files" label) is left as it is.
		local colored_title = name:find("Title$") and hl.bg and hl.bg ~= old_bg and hl.bg ~= normal.bg
		if not colored_title then
			-- Borderless themes hide borders and titles by drawing them in the background color.
			if hl.fg and (hl.fg == hl.bg or hl.fg == old_bg) then
				hl.fg = surface == "selection" and text or shades[surface]
			end
			hl.bg = shades[surface]
			hl.reverse = nil
			hl.default = nil
			vim.api.nvim_set_hl(0, name, hl)
		end
	end
end

function M.setup()
	vim.api.nvim_create_autocmd("ColorScheme", {
		group = vim.api.nvim_create_augroup("TelescopeBackground", { clear = true }),
		desc = "Give Telescope a background distinct from the editor",
		callback = M.apply,
	})
	M.apply()
end

return M
