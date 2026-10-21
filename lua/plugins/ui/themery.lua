return {
	"zaldih/themery.nvim",
	dependencies = { "Canon.nvim" },
	-- event = "VeryLazy",
	config = function()
		local themery_status_ok, themery = pcall(require, "themery")
		if not themery_status_ok then
			return
		end
		themery.setup({
			themes = {
				"canon-desktop",
				-- "zenbones",
				-- "kanagawabones",
				-- "horizon",
				-- "horizon-extended",
				-- "mellow",
				-- "carbonfox",
				-- "ethereal",
				-- "ashen",
				"default",
				"vague",
				"oasis",
				"matrix",
				"catppuccin",

				"canon",
				"canon-onedark",
				"canon-onelight",
				"canon-github",
				"canon-dark_horizon",
				-- "oxocarbon",
				-- "nightblossom",
				-- "oneiroi-melatonin",
				-- "electron-vue-darker",
				-- "candyland",
				-- "sequoia-insomnia",
				-- "nightfall",
				-- "helix",
				-- "bloodmoon",
				-- "witchesbrew",
				-- "imperial",
				-- "nes",
				-- "coal",
				-- "yugen",
				-- "poimandres",
				-- "onedark",
				-- "onelight",
				-- "onedark_vivid",
				-- "onedark_dark",
				-- "vaporwave",
				-- "no-clown-fiesta",
			},
			-- themeConfigFile = "~/.config/nvim/lua/configs/ui/colorscheme.lua", -- Described below
			livePreview = true, -- Apply theme while browsing. Default to true.
		})
		-- Themery restores a saved local theme during bootstrap. Desktop is the startup
		-- default; selecting an alternative here pauses sync until :CanonDesktop.
		vim.cmd.colorscheme("canon-desktop")
		vim.keymap.set("n", "<leader>th", function()
			vim.cmd.colorscheme("canon-desktop")
		end, { desc = "Seguir el tema del escritorio", silent = true })
	end,
}
