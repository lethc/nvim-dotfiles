return {
	-- Canon follows the palette published by the shared desktop theme manager.
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		opts = {
			flavour = "mocha",
			transparent_background = true, -- disables setting the background color.
			custom_highlights = function(colors)
				return {
					WinSeparator = {
						fg = colors.surface0,
					},
				}
			end,
			color_overrides = {
				mocha = {
					base = "#000000",
					mantle = "#000000",
				},
			},
			integrations = {
				notify = true,
				mason = true,
				fzf = true,
				aerial = true,
			},
		},
	},
	{
		"lethc/matrix-nvim",
		priority = 1000,
		config = function()
			local theme = require("matrix-theme")

			-- Configuración personalizada
			theme.setup({
				colors = {
					bg = "#0a120a", -- Fondo más oscuro
					accent = "#aaffaa", -- Verde más brillante
					-- etc...
				},
			})

			-- Aplicar el tema
			-- vim.cmd.colorscheme("matrix")
		end,
	},
	{
		"uhs-robert/oasis.nvim",
		lazy = false,
		config = function()
			require("oasis").setup({
				style = "rose",
				themed_syntax = true,
				styles = {
					bold = true,
					italic = true,
					underline = true,
					undercurl = true,
					strikethrough = true,
				},
				transparent = false,
				terminal_colors = true,
			})
			-- vim.cmd.colorscheme("oasis")
		end,
	},
	-- Vague (alternative)
	{
		"vague2k/vague.nvim",
		lazy = true,
		priority = 1000,
		config = function()
			require("vague").setup({
				transparent = false,
				style = {
					comments = "italic",
					conditionals = "none",
					functions = "none",
					keywords = "none",
					headings = "bold",
					operators = "none",
					keyword_return = "none",
					strings = "italic",
					variables = "none",
				},
			})
		end,
	},
	{
		"lethc/Canon.nvim",
		lazy = false,
		priority = 1100,
		config = function()
			vim.g.canon_transparent = true
			vim.g.canon_italic_comments = true
			vim.g.canon_italic_functions = false
			vim.g.canon_bold_functions = false
			vim.g.canon_bold_keywords = false
			vim.g.canon_italic_keywords = false

			-- Onedark
			vim.g.canon_onedark_transparent = false
			vim.g.canon_onedark_italic_comments = true
			vim.g.canon_onedark_italic_functions = true
			vim.g.canon_onedark_bold_functions = true
			vim.g.canon_onedark_bold_keywords = false
			vim.g.canon_onedark_italic_keywords = true
			vim.g.canon_onedark_bold_booleans = true
			vim.g.canon_onedark_italic_booleans = false
			vim.g.canon_onedark_bold_variables = false
			vim.g.canon_onedark_italic_variables = false

			vim.g.canon_onelight_transparent = false

			require("canon-desktop").setup({
				sync = true,
				transparent = false,
				comment_style = "italic",
				function_style = "bold,italic",
				keyword_style = "italic",
				boolean_style = "bold",
			})
			vim.cmd.colorscheme("canon-desktop")
		end,
	},
}
