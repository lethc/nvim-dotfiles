-- One diagnostic sign per line, with a counter.
--
-- Replaces the built-in "signs" diagnostic handler: instead of one sign per diagnostic (which
-- fills both slots of signcolumn=yes:2 and can hide git / dap signs), each line gets a single
-- sign made of:
--   * the icon of the most severe diagnostic on that line (colored with DiagnosticSign<Severity>)
--   * a superscript with how many diagnostics the line has in total, when there is more than one
--       ""   -> 1 error           "²"  -> 2 diagnostics, worst one is an error
--       "⁹"  -> 9 diagnostics     "⁺"  -> 10 or more
-- Diagnostics from every source (LSP client / linter namespace) are merged per line.
-- The full messages are still shown in the float opened by <leader>lj / <leader>lk.
local M = {}

local api = vim.api
local severity = vim.diagnostic.severity

local ns = api.nvim_create_namespace("diagnostic_line_signs")

local SUPERSCRIPT = { "²", "³", "⁴", "⁵", "⁶", "⁷", "⁸", "⁹" }

local HL = {
	[severity.ERROR] = "DiagnosticSignError",
	[severity.WARN] = "DiagnosticSignWarn",
	[severity.INFO] = "DiagnosticSignInfo",
	[severity.HINT] = "DiagnosticSignHint",
}

local FALLBACK_ICON = {
	[severity.ERROR] = "E",
	[severity.WARN] = "W",
	[severity.INFO] = "I",
	[severity.HINT] = "H",
}

-- shown[bufnr][namespace] = diagnostics currently displayed for that source
local shown = {}
-- Sign icons from vim.diagnostic.config({ signs = { text = ... } }), refreshed on every show.
local icons = {}

local function counter(n)
	if n <= 1 then
		return " "
	end
	return SUPERSCRIPT[n - 1] or "⁺"
end

local function sign_text(sev, n)
	local icon = vim.trim(icons[sev] or "")
	if icon == "" then
		icon = FALLBACK_ICON[sev]
	end
	-- A sign is at most 2 cells: keep the icon alone if it already takes both.
	if vim.fn.strdisplaywidth(icon) >= 2 then
		return icon
	end
	return icon .. counter(n)
end

local function render(bufnr)
	if not api.nvim_buf_is_valid(bufnr) then
		shown[bufnr] = nil
		return
	end
	if not api.nvim_buf_is_loaded(bufnr) then
		-- Diagnostics can arrive for buffers that are not loaded yet: draw them on load.
		api.nvim_create_autocmd("BufRead", {
			buffer = bufnr,
			once = true,
			callback = function()
				render(bufnr)
			end,
		})
		return
	end

	api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)

	local lines = {}
	for _, diagnostics in pairs(shown[bufnr] or {}) do
		for _, d in ipairs(diagnostics) do
			local line = lines[d.lnum]
			if not line then
				line = { severity = d.severity, count = 0 }
				lines[d.lnum] = line
			end
			line.count = line.count + 1
			-- Lower number = more severe (ERROR = 1 ... HINT = 4).
			if d.severity < line.severity then
				line.severity = d.severity
			end
		end
	end

	local line_count = api.nvim_buf_line_count(bufnr)
	for lnum, line in pairs(lines) do
		if lnum < line_count then
			api.nvim_buf_set_extmark(bufnr, ns, lnum, 0, {
				sign_text = sign_text(line.severity, line.count),
				sign_hl_group = HL[line.severity],
				priority = 10,
			})
		end
	end
end

function M.setup()
	vim.diagnostic.handlers.signs = {
		show = function(namespace, bufnr, diagnostics, opts)
			bufnr = (bufnr == 0 or bufnr == nil) and api.nvim_get_current_buf() or bufnr
			if opts and type(opts.signs) == "table" and opts.signs.text then
				icons = opts.signs.text
			end
			shown[bufnr] = shown[bufnr] or {}
			shown[bufnr][namespace] = diagnostics
			render(bufnr)
		end,
		hide = function(namespace, bufnr)
			bufnr = (bufnr == 0 or bufnr == nil) and api.nvim_get_current_buf() or bufnr
			if shown[bufnr] then
				shown[bufnr][namespace] = nil
			end
			render(bufnr)
		end,
	}

	api.nvim_create_autocmd("BufWipeout", {
		group = api.nvim_create_augroup("DiagnosticLineSigns", { clear = true }),
		callback = function(args)
			shown[args.buf] = nil
		end,
	})
end

return M
