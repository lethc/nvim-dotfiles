-- Toggle between the full gutter and a minimal one.
--   full    : statuscol.nvim (fold arrows + absolute/relative numbers + signs)
--   minimal : no line numbers, no fold column, default 'statuscolumn' (only the sign column,
--             so diagnostic / git / dap icons are still visible)
-- Bound to <leader>Ug through Snacks.toggle (see plugins/one/snacks.lua).
local M = {}

local STATUSCOL = "%{%v:lua.require('statuscol').get_statuscol_string()%}"
local WIN_OPTS = { "number", "relativenumber", "foldcolumn", "statuscolumn" }

local minimal = false

-- Windows the toggle should touch: normal, non-floating windows showing a regular buffer.
local function eligible(win)
	if vim.api.nvim_win_get_config(win).relative ~= "" then
		return false
	end
	return vim.bo[vim.api.nvim_win_get_buf(win)].buftype == ""
end

local function to_minimal(win)
	local saved = {}
	for _, o in ipairs(WIN_OPTS) do
		saved[o] = vim.wo[win][o]
	end
	-- Keep the first snapshot if the window is already minimal.
	if vim.w[win].gutter_saved == nil then
		vim.w[win].gutter_saved = saved
	end
	vim.wo[win].number = false
	vim.wo[win].relativenumber = false
	vim.wo[win].foldcolumn = "0"
	vim.wo[win].statuscolumn = ""
end

local function to_full(win)
	-- Restore exactly what the window had; windows created while minimal get the defaults.
	local saved = vim.w[win].gutter_saved
		or { number = true, relativenumber = true, foldcolumn = "1", statuscolumn = STATUSCOL }
	for _, o in ipairs(WIN_OPTS) do
		vim.wo[win][o] = saved[o]
	end
	vim.w[win].gutter_saved = nil
end

function M.is_minimal()
	return minimal
end

function M.set(value)
	minimal = value
	local apply = value and to_minimal or to_full
	-- Global values so windows opened later start in the chosen mode.
	vim.go.number = not value
	vim.go.relativenumber = not value
	vim.go.foldcolumn = value and "0" or "1"
	vim.go.statuscolumn = value and "" or STATUSCOL
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		if eligible(win) then
			apply(win)
		end
	end
end

function M.toggle()
	M.set(not minimal)
end

return M
