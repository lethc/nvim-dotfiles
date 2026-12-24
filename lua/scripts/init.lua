-- CursorLineBG is the highlight nvim-cmp uses for the selected completion item (see
-- winhighlight in plugins/lsp/cmp.lua). It follows the active colorscheme: it is linked to the
-- theme's own selection colors (PmenuSel, or Visual if the theme does not define it) and is
-- re-applied on every ColorScheme event, because :colorscheme clears user-defined highlights.
local function apply_completion_selection()
	local defined = next(vim.api.nvim_get_hl(0, { name = "PmenuSel", link = false })) ~= nil
	vim.api.nvim_set_hl(0, "CursorLineBG", { link = defined and "PmenuSel" or "Visual" })
end
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("CompletionSelectionColor", { clear = true }),
	desc = "Make the completion selection color follow the colorscheme",
	callback = apply_completion_selection,
})
apply_completion_selection()

-- blink.cmp menu colors (kind icons, matches, borders, selection) derived from the colorscheme
require("config.blink-highlights").setup()

-- Telescope background distinct from the editor background, in every colorscheme
require("config.telescope-highlights").setup()

-- Keymaps for the builtin multiple cursors
require("config.multicursor")

-- Load keymaps after plugins are set up
local ok_keymaps, err_keymaps = pcall(require, "config.keymaps")

if not ok_keymaps and not err_keymaps:find("not found") then
	vim.notify("Error loading config.keymaps: " .. err_keymaps, vim.log.levels.ERROR)
end

-- Load additional functions
local ok_functs, err_functs = pcall(require, "config.functs")
if not ok_functs and not err_functs:find("not found") then
	vim.notify("Error loading config.functions: " .. err_functs, vim.log.levels.ERROR)
end
-- vim.deprecate = function() end -- Hide deprecation warnings (plugins should update soon)
-- MD_to_Anki script
local md_to_anki = require("scripts.md_to_anki")
-- <leader>ak : ejecuta md-to-anki preguntando -n, -i y --sync
vim.keymap.set("n", "<leader>ak", md_to_anki.run, {
  desc = "md-to-anki: generar flashcards desde la nota actual",
})
-- <leader>aK (opcional): ejecuta con los valores por defecto, sin preguntar nada
vim.keymap.set("n", "<leader>aK", md_to_anki.run_rapido, {
  desc = "md-to-anki: generar flashcards (rapido, sin preguntas)",
})
