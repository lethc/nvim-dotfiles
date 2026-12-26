return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "helix",
		plugins = {
			marks = true, -- shows a list of your marks on ' and `
			registers = true, -- shows your registers on " in NORMAL or <C-r> in INSERT mode
			spelling = {
				enabled = true, -- enabling this will show WhichKey when pressing z= to select spelling suggestions
				suggestions = 20, -- how many suggestions should be shown in the list?
			},
			-- the presets plugin, adds help for a bunch of default keybindings in Neovim
			-- No actual key bindings are created
			presets = {
				operators = false, -- adds help for operators like d, y, ... and registers them for motion / text object completion
				motions = true, -- adds help for motions
				text_objects = true, -- help for text objects triggered after entering an operator
				windows = true, -- default bindings on <c-w>
				nav = true, -- misc bindings to work with windows
				z = true, -- bindings for folds, spelling and others prefixed with z
				g = true, -- bindings for prefixed with g
			},
		},
		win = {
			-- don't allow the popup to overlap with the cursor
			no_overlap = true,
			-- width = 1,
			-- height = { min = 4, max = 25 },
			-- col = 0,
			-- row = math.huge,
			border = "rounded",
			padding = { 1, 2 }, -- extra window padding [top/bottom, right/left]
			title = true,
			title_pos = "center",
			zindex = 1000,
			-- Additional vim.wo and vim.bo options
			bo = {},
			wo = {
				-- winblend = 10, -- value between 0-100 0 for fully opaque and 100 for fully transparent
			},
		},
		layout = {
			width = { min = 20, max = 50 }, -- min and max width of the columns
			spacing = 3, -- spacing between columns
		},
		keys = {
			scroll_down = "<c-d>", -- binding to scroll down inside the popup
			scroll_up = "<c-u>", -- binding to scroll up inside the popup
		},
		replace = {
			key = {
				function(key)
					return require("which-key.view").format(key)
				end,
				-- { "<Space>", "SPC" },
			},
			desc = {
				{ "<Plug>%(?(.*)%)?", "%1" },
				{ "^%+", "" },
				{ "<[cC]md>", "" },
				{ "<[cC][rR]>", "" },
				{ "<[sS]ilent>", "" },
				{ "^lua%s+", "" },
				{ "^call%s+", "" },
				{ "^:%s*", "" },
			},
		},
		show_help = true, -- show help message on the command line when the popup is visible
		triggers = {
			{ "<auto>", mode = "nisotc" },
		},
		mode = "n", -- NORMAL mode
		-- prefix = "<leader>",
		buffer = nil, -- Global mappings. Specify a buffer number for buffer local mappings
		silent = true, -- use `silent` when creating keymaps
		noremap = true, -- use `noremap` when creating keymaps
		nowait = true, -- use `nowait` when creating keymaps
		remap = false,
		delay = 300,
		icons = {
			breadcrumb = "\u{00bb}", -- »
			separator = "\u{279c}", -- ➜
			group = "",
		},
		spec = {
			{ "<leader>1", "1gt", hidden = true },
			{ "<leader>2", "2gt", hidden = true },
			{ "<leader>3", "3gt", hidden = true },
			{ "<leader>4", "4gt", hidden = true },
			{ "<leader>5", "5gt", hidden = true },
			{ "<leader>6", "6gt", hidden = true },
			{ "<leader>7", "7gt", hidden = true },
			{ "<leader>8", "8gt", hidden = true },
			{ "<leader>9", "1gt", hidden = true },
			{ "<leader>0", "1gT", hidden = true }, -- Move to the last tab
			-- { "<leader>a", group = "Harpoon", icon = { icon = "󰠳", color = "orange" } },
			-- { "<leader>aa", "<cmd>HarpoonAdd<CR>", desc = "Add to Harpoon" },
			-- { "<leader>aw", "<cmd>HarpoonQuickMenu<CR>", desc = "Toggle Window Menu" },
			-- { "<leader>a1", "<cmd>Harpoon1<CR>", desc = "Go to 1" },
			-- { "<leader>a2", "<cmd>Harpoon2<CR>", desc = "Go to 2" },
			-- { "<leader>a3", "<cmd>Harpoon3<CR>", desc = "Go to 3" },
			-- { "<leader>a4", "<cmd>Harpoon4<CR>", desc = "Go to 4" },
			-- { "<leader>a5", "<cmd>Harpoon5<CR>", desc = "go to 5" },
			-- { "<leader>a6", "<cmd>Harpoon6<CR>", desc = "Go to 6" },
			-- { "<leader>a7", "<cmd>Harpoon7<CR>", desc = "Go to 7" },
			-- { "<leader>a8", "<cmd>Harpoon8<CR>", desc = "go to 8" },
			-- { "<leader>a9", "<cmd>Harpoon9<CR>", desc = "Go to 9" },
			-- { "<leader>an", "<cmd>HarpoonNext<CR>", desc = "Next", icon = { icon = "󰒭", color = "orange" } },
			-- { "<leader>ap", "<cmd>HarpoonPrevious<CR>", desc = "Previous", icon = { icon = "󰒮", color = "orange" } },

			{ "<leader><leader>c", group = "Search-Replace", icon = { icon = "󰛔", color = "cyan" } },
			{ "<leader><leader>cW", "<CMD>SearchReplaceSingleBufferCWORD<CR>", desc = "[W]ORD" },
			{ "<leader><leader>cb", group = "Search-Replace-MultiBuffer" },
			{ "<leader><leader>cbW", "<CMD>SearchReplaceMultiBufferCWORD<CR>", desc = "[W]ORD" },
			{ "<leader><leader>cbe", "<CMD>SearchReplaceMultiBufferCExpr<CR>", desc = "[e]xpr" },
			{ "<leader><leader>cbf", "<CMD>SearchReplaceMultiBufferCFile<CR>", desc = "[f]ile" },
			{ "<leader><leader>cbo", "<CMD>SearchReplaceMultiBufferOpen<CR>", desc = "[o]pen" },
			{
				"<leader><leader>cbs",
				"<CMD>SearchReplaceMultiBufferSelections<CR>",
				desc = "SearchReplaceMultiBuffer [s]elction list",
			},
			{ "<leader><leader>cbw", "<CMD>SearchReplaceMultiBufferCWord<CR>", desc = "[w]ord" },
			{ "<leader><leader>ce", "<CMD>SearchReplaceSingleBufferCExpr<CR>", desc = "[e]xpr" },
			{ "<leader><leader>cf", "<CMD>SearchReplaceSingleBufferCFile<CR>", desc = "[f]ile" },
			{ "<leader><leader>co", "<CMD>SearchReplaceSingleBufferOpen<CR>", desc = "[o]pen" },
			{
				"<leader><leader>cs",
				"<CMD>SearchReplaceSingleBufferSelections<CR>",
				desc = "SearchReplaceSingleBuffer [s]elction list",
			},
			{
				"<leader><leader>cw",
				"<CMD>SearchReplaceSingleBufferCWord<CR>",
				desc = "[w]ord",
				nowait = true,
				remap = false,
			},

			{ "<leader>dd", group = "Debug with Dap" },
			{ "<leader>ddO", "<cmd>lua require'dap'.step_out()<cr>", desc = "Out" },
			{
				"<leader>ddb",
				"<cmd>lua require'dap'.toggle_breakpoint()<cr>",
				desc = "Breakpoint",
			},
			{ "<leader>ddc", "<cmd>lua require'dap'.continue()<cr>", desc = "Continue" },
			{ "<leader>ddi", "<cmd>lua require'dap'.step_into()<cr>", desc = "Into" },
			{ "<leader>ddl", "<cmd>lua require'dap'.run_last()<cr>", desc = "Last" },
			{ "<leader>ddo", "<cmd>lua require'dap'.step_over()<cr>", desc = "Over" },
			{ "<leader>ddr", "<cmd>lua require'dap'.repl.toggle()<cr>", desc = "Repl" },
			{ "<leader>ddu", "<cmd>lua require'dapui'.toggle()<cr>", desc = "UI" },
			{ "<leader>ddx", "<cmd>lua require'dap'.terminate()<cr>", desc = "Exit" },

			{ "<leader>f", group = "DiffView", icon = { icon = "", color = "green" } },
			{ "<leader>fc", "<cmd>DiffviewClose<cr>", desc = "Close DiffView" },
			{ "<leader>ff", "<cmd>DiffviewFocusFiles<cr>", desc = "Focus Files DiffView" },
			{ "<leader>fh", "<cmd>DiffviewFileHistory<cr>", desc = "History Files DiffView" },
			{
				"<leader>fj",
				"<cmd>DiffviewFileHistory %<cr>",
				desc = "History Current File DiffView",
			},
			{ "<leader>fr", "<cmd>DiffviewRefresh<cr>", desc = "Refresh DiffView" },
			{ "<leader>ft", "<cmd>DiffviewToggleFiles<cr>", desc = "Toggle Files DiffView" },
			{ "<leader>fv", "<cmd>DiffviewOpen<cr>", desc = "Open DiffView" },
			{ "<leader>g", group = "Git" },
			{ "<leader>gC", "<cmd>Telescope git_bcommits<cr>", desc = "Checkout buffers commit" },
			{
				"<leader>gR",
				"<cmd>lua require 'gitsigns'.reset_buffer()<cr>",
				desc = "Reset Buffer",
			},
			{ "<leader>ga", "<cmd>AdvancedGitSearch<cr>", desc = "Advanced Git Search" },
			{ "<leader>gb", "<cmd>Telescope git_branches<cr>", desc = "Checkout branch" },
			{ "<leader>b", "<Cmd>lua require('telescope.builtin').buffers({sort_lastused = true, previewer = true})<CR>", desc = "Telescope buffers",
			},
			{ "<leader>gc", "<cmd>Telescope git_commits<cr>", desc = "Checkout commit" },
			{ "<leader>gd", "<cmd>Gitsigns diffthis HEAD<cr>", desc = "Diff" },
			{ "<leader>gj", "<cmd>lua require 'gitsigns'.next_hunk()<cr>", desc = "Next Hunk" },
			{ "<leader>gk", "<cmd>lua require 'gitsigns'.prev_hunk()<cr>", desc = "Prev Hunk" },
			{ "<leader>gl", "<cmd>lua require 'gitsigns'.blame_line()<cr>", desc = "Blame" },
			{ "<leader>go", "<cmd>Telescope git_status<cr>", desc = "Open changed file" },
			{
				"<leader>gp",
				"<cmd>lua require 'gitsigns'.preview_hunk()<cr>",
				desc = "Preview Hunk",
			},
			{ "<leader>gr", "<cmd>lua require 'gitsigns'.reset_hunk()<cr>", desc = "Reset Hunk" },
			{ "<leader>gs", "<cmd>lua require 'gitsigns'.stage_hunk()<cr>", desc = "Stage Hunk" },
			{
				"<leader>gu",
				"<cmd>lua require 'gitsigns'.undo_stage_hunk()<cr>",
				desc = "Undo Stage Hunk",
			},
			{ "<leader>i", group = "Directory", icon = { icon = "", color = "purple" } },
			{
				"<leader>ic",
				"<cmd>lcd %:p:h<cr>:pwd<CR>",
				desc = "Change Directory only for current window",
			},
			{ "<leader>ii", "<cmd>cd %:p:h<cr>:pwd<CR>", desc = "Change Directory" },
			{ "<leader>iv", "<cmd>pwd<cr>", desc = "View Current Directory" },

			{ "<leader>l", group = "LSP", icon = { icon = "󰘦", color = "orange" } },

            { "<leader>lH", "<cmd>lua vim.lsp.buf.hover()<cr>", desc = "Hover" },
			-- { "<leader>lO", "<cmd>Lspsaga term_toggle<cr>", desc = "Toggle Terminal" },
			{ "<leader>lR", "<cmd>lua vim.lsp.buf.rename()<cr>", desc = "Rename" },
			{ "<leader>lS", "<cmd>lua vim.lsp.buf.document_symbol()<cr>", desc = "Document Symbols" },
			{ "<leader>lW", "<cmd>lua vim.diagnostic.setqflist()<cr>", desc = "Workspace Diagnostics split", },
			{ "<leader>la", "<cmd>lua vim.lsp.buf.code_action()<cr>", desc = "Code Action" },

			{ "<leader>lc", group = "Call hierarchy" },
			{ "<leader>lci", "<cmd>lua vim.lsp.buf.incoming_calls()<cr>", desc = "Incomming Calls" },
			{ "<leader>lco", "<cmd>lua vim.lsp.buf.outgoing_calls()<cr>", desc = "Outgoing Calls" },
			{ "<leader>ld", "<cmd>lua vim.diagnostic.setloclist()<cr>", desc = "Document Diagnostics", },
			{
				"<leader>lf",
				'<CMD>lua require("conform").format({ async = true, lsp_fallback = true })<CR>',
				desc = "Format",
			},
			{ "<leader>lg", group = "Go To" },
			{ "<leader>lgD", "<cmd>lua vim.lsp.buf.type_definition()<cr>", desc = "Go to Type Definition", },
			{ "<leader>lgd", "<cmd>lua vim.lsp.buf.definition()<cr>", desc = "Go to Definition" },
			{
				"<leader>lgi",
				"<cmd>lua vim.lsp.buf.implementation()<cr>",
				desc = "Go to Implementation",
			},
			{ "<leader>li", "<cmd>LspInfo<cr>", desc = "Info" },
            { "<leader>lj", "<cmd>lua vim.diagnostic.jump({ count = 1, float = true })<CR>", desc = "Next Diagnostic" },
            { "<leader>lk", "<cmd>lua vim.diagnostic.jump({ count = -1, float = true })<cr>", desc = "Prev Diagnostic" },
			{ "<leader>ll", "<cmd>lua vim.diagnostic.open_float()<cr>", desc = "Line Diagnostic" },
			-- { "<leader>ln", "<cmd>Navbuddy<cr>", desc = "Navbuddy" },
			-- { "<leader>lo", "<cmd>Lspsaga outline<cr>", desc = "Toggle outline" },
			{ "<leader>lp", group = "Peek..." },
			{
				"<leader>lpD",
				"<cmd>lua require('lspeek').peek_type_definition()<cr>",
				desc = "Peek Type Definition",
			},
			{ "<leader>lpd", "<cmd>lua require('lspeek').peek_definition()<cr>", desc = "Peek Definition" },
			{ "<leader>lr", "<cmd>lua vim.lsp.buf.rename()<cr>", desc = "Rename" },
			{ "<leader>ls", group = "Status LSP" },
			{ "<leader>lsl", "<cmd>LspStart ltex<cr>", desc = "Start ltex" },
			{ "<leader>lss", "<cmd>LspStop ltex<cr>", desc = "Stop LSP ltex" },
			{ "<leader>lsh", "<cmd>LspStop harper_ls<cr>", desc = "Stop LSP harper" },
			{ "<leader>lst", "<cmd>LspStart tailwindcss<cr>", desc = "Start tailwindcss" },
			{ "<leader>lt", group = "Telescope" },
			{ "<leader>ltK", "<cmd>lua vim.lsp.buf.hover()<CR>", desc = "show hover" },
			{
				"<leader>ltS",
				"<cmd>Telescope lsp_dynamic_workspace_symbols<cr>",
				desc = "Workspace Symbols",
			},
			{ "<leader>lta", "<cmd>lua vim.lsp.buf.code_action()<cr>", desc = "Code Action" },
			{
				"<leader>ltd",
				"<cmd>Telescope diagnostics bufnr=0<cr>",
				desc = "Document Diagnostics",
			},
            {
                "<leader>ltj",
                "<cmd>lua vim.diagnostic.jump({ count = 1, buffer = 0 })<CR>",
                desc = "Next Diagnostic",
            },
            {
                "<leader>ltk",
                "<cmd>lua vim.diagnostic.jump({ count = -1, buffer = 0 })<cr>",
                desc = "Prev Diagnostic",
            },
			{ "<leader>ltl", "<cmd>lua vim.lsp.codelens.run()<cr>", desc = "CodeLens Action" },
			{ "<leader>ltq", "<cmd>lua vim.lsp.diagnostic.set_loclist()<cr>", desc = "Quickfix" },
			{ "<leader>ltr", "<cmd>lua vim.lsp.buf.rename()<cr>", desc = "rename" },
			{
				"<leader>lts",
				"<cmd>Telescope lsp_document_symbols<cr>",
				desc = "Document Symbols",
			},
			{ "<leader>ltw", "<cmd>Telescope diagnostics<cr>", desc = "Workspace Diagnostics" },
			{
				"<leader>lu",
				"<cmd>lua vim.diagnostic.open_float()<cr>",
				desc = "Cursor Diagnostic",
			},
			{
				"<leader>lw",
				"<cmd>lua vim.diagnostic.setqflist()<cr>",
				desc = "Workspace Diagnostics",
			},
			{ "<leader>m", group = "Markdown Obsidian", icon = { icon = "", color = "azure" } },
			{ "<leader>mF", "<cmd>Obsidian tags<CR>", desc = "find Tags" },
			{ "<leader>mI", "<cmd>Obsidian link_new<CR>", desc = "Create new link" },
			{ "<leader>mR", "<cmd>Obsidian rename<CR>", desc = "Rename File" },
			{ "<leader>mT", "<cmd>Obsidian tomorrow<cr>", desc = "Open Tomorrow File" },
			{ "<leader>md", "<cmd>Obsidian dailies<CR>", desc = "Dailies" },
			{ "<leader>me", "<cmd>Obsidian template<CR>", desc = "Template" },
			{
				"<leader>mf",
				function()
					-- One row per line: marksman and obsidian-ls both answer on links
					local seen, make_entry = {}, require("telescope.make_entry").gen_from_quickfix()
					local per_file = {}
					require("telescope.builtin").lsp_references({
						include_declaration = false,
						entry_maker = function(item)
							local key = item.filename .. ":" .. item.lnum
							if not seen[key] then
								seen[key] = true
								per_file[item.filename] = (per_file[item.filename] or 0) + 1
								local name = vim.fs.basename(item.filename)
								local entry = make_entry(item)
								entry.ordinal = name
								-- Only the file name, plus the line when a file has several references
								entry.display = function()
									return per_file[item.filename] > 1 and name .. ":" .. item.lnum or name
								end
								return entry
							end
						end,
					})
				end,
				desc = "find References",
			},
			{ "<leader>mi", "<cmd>Obsidian links<CR>", desc = "List Link" },
			{ "<leader>mM", "<cmd>Markview<CR>", desc = "Enable Markview" },
			{ "<leader>mm", group = "  More Markdown" },
			{ "<leader>mme", "<cmd>EasyTablesImportThisTable<cr>", desc = "Edit current table" },
			{ "<leader>mmj", "<cmd>InsertRowBelow<cr>", desc = "Insert Row Below in Table" },
			{ "<leader>mmk", "<cmd>InsertRowAbove<cr>", desc = "Insert Row Above in Table" },
			{ "<leader>mml", "<cmd>InsertColumnRight<cr>", desc = "Insert Column Right in Table" },
			{ "<leader>mmh", "<cmd>InsertColumnLeft<cr>", desc = "Insert Column Right in Table" },
			{ "<leader>mms", "<cmd>ExportTable<cr>", desc = "Save changes to table" },
			{ "<leader>mn", "<cmd>Obsidian new<CR>", desc = "Create new file" },
			{ "<leader>mO", "<cmd>Obsidian open<cr>", desc = "Open File" },
			{ "<leader>mp", "<cmd>PencilToggle<CR>", desc = "Pencil Toggle" },
			{ "<leader>mq", "<cmd>Obsidian quick_switch<CR>", desc = "Quick Switch" },
			{ "<leader>ms", "<cmd>Obsidian search<CR>", desc = "Search File" },
			{ "<leader>mo", "<cmd>Obsidian today<cr>", desc = "Open Today File" },
			{ "<leader>mx", "<cmd>Obsidian extract_note<cr>", desc = "Extract Note" },
			{ "<leader>my", "<cmd>Obsidian yesterday<cr>", desc = "Open Yesterday File" },
			{ "<leader>p", group = "Preview", icon = { icon = "", color = "yellow" } },
			{ "<leader>pM", "<cmd>MarkdownPreviewStop<CR>", desc = "Stop Markdown" },
			{ "<leader>ph", "<cmd>Bracey<CR>", desc = "Preview HTML" },
			{ "<leader>pm", "<cmd>MarkdownPreview<CR>", desc = "Markdown" },
			{ "<leader>pp", "<cmd>PlantUMLRun<CR>", desc = "Plantuml" },
			{ "<leader>pt", "<cmd>VimtexCompile<CR>", desc = "LaTeX" },
			{ "<leader>ptt", "<cmd>VimtexCompile<CR>", desc = "LaTeX" },
			{ "<leader>ptw", "<cmd>VimtexCountWords<CR>", desc = "spell word" },
			{ "<leader>r", group = "Run-Code" },
			{ "<leader>rc", "<cmd>RunCode<CR>", desc = "Run Code" },
			{ "<leader>rf", "<cmd>RunFile<CR>", desc = "Run File" },
			{ "<leader>ro", "<cmd>CompilerOpen<CR>", desc = "Open Compiler" },
			{ "<leader>rp", "<cmd>RunProject<CR>", desc = "Run Project" },
			{ "<leader>s", group = "Search FZF", icon = { icon = "󰥨", color = "blue" } },
			{ "<leader>sF", "<Cmd>Telescope live_grep<CR>", desc = "Find Text" },
			{
				"<leader>sb",
				"<Cmd>lua require('telescope.builtin').buffers({sort_lastused = true, previewer = true})<CR>",
				desc = "Buffers",
			},
			{
				"<leader>sc",
				"<cmd>Telescope colorschemes<cr>",
				desc = "Colorscheme",
			},
			-- { "<leader>sf", "<cmd>lua require('telescope.builtin').find_files(require('telescope.themes').get_dropdown{previewer = false})<cr>", desc = "Find files" },
			{
				"<leader>sf",
				"<Cmd>lua require('telescope.builtin').find_files({previewer = true})<CR>",
				desc = "Find files",
			},
			{ "<leader>sh", group = "Help" },
			{ "<leader>shh", "<cmd>Telescope help_tags<cr>", desc = "Help Tags" },
			{ "<leader>shm", "<cmd>Telescope man_pages<cr>", desc = "Man Pages" },
			{ "<leader>si", "<cmd>Telescope notify<CR>", desc = "Notifications" },
			{
				"<leader>sl",
				"<cmd>Telescope registers<cr>",
				desc = "Registers History",
			},
			{ "<leader>sr", "<cmd>Telescope oldfiles<cr>", desc = "Recent File" },
			{ "<leader>sm", "<cmd>Telescope smart_open<cr>", desc = "Smart Open" },
			{ "<leader>ss", "<cmd>Obsidian search<CR>", desc = "Personal Files" },

			{ "<leader>so", group = "Comment To-dos" },
			{
				"<leader>soo",
				"<cmd>Trouble todo focus=true filter = {tag = {TEST}}<CR>",
				desc = "Search just for TODAY",
			},
			{
				"<leader>sod",
				"<cmd>Trouble todo focus=true filter = {tag = {FIX}}<cr>",
				desc = "Search just for DELAYED",
			},
			{
				"<leader>so1",
				"<cmd>Trouble todo focus=true filter = {tag = {HACK}}<cr>",
				desc = "Search just for WEEK",
			},
			{
				"<leader>so2",
				"<cmd>Trouble todo focus=true filter = {tag = {PERF}}<cr>",
				desc = "Search just for MONTH",
			},
			{ "<leader>som", group = "Schedules" },
			{
				"<leader>somp",
				"<cmd>Trouble todo focus=true filter = {tag = {PREF}}<cr>",
				desc = "Search just for PERF",
			},
			{
				"<leader>somt",
				"<cmd>Trouble todo focus=true filter = {tag = {TODO}}<cr>",
				desc = "Search just for TODO",
			},
			{
				"<leader>somw",
				"<cmd>Trouble todo focus=true filter = {tag = {WARN}}<cr>",
				desc = "Search just for WARNING",
			},
			{
				"<leader>soma",
				"<cmd>Trouble todo focus=true<cr>",
				desc = "Search all",
			},
			{
				"<leader>somf",
				"<cmd>Trouble todo focus=true filter = {tag = {FIX}}<cr>",
				desc = "Search just for FIX",
			},
			{
				"<leader>somh",
				"<cmd>Trouble todo focus=true filter = {tag = {HACK}}<cr>",
				desc = "Search just for HACK",
			},
			{
				"<leader>somn",
				"<cmd>Trouble todo focus=true filter = {tag = {NOTE}}<cr>",
				desc = "Search just for NOTE",
			},
			-- { "<leader>st", group = "Trouble.nvim" },
			-- { "<leader>sta", "<cmd>TroubleToggle quickfix<cr>", desc = "QuickFix" },
			-- { "<leader>stc", "<cmd>TroubleClose<cr>", desc = "Close Trouble" },
			-- {
			--     "<leader>std",
			--     "<cmd>TroubleToggle document_diagnostics<cr>",
			--     desc = "Document Trouble",
			-- },
			-- { "<leader>stl", "<cmd>TroubleToggle lsp_references<cr>", desc = "lsp_references" },
			-- { "<leader>sto", "<cmd>TroubleRefresh<cr>", desc = "Refresh Trouble" },
			-- { "<leader>str", "<cmd>TroubleToggle loclist<cr>", desc = "loclist" },
			-- { "<leader>stt", "<cmd>TroubleToggle<cr>", desc = "Toggle Trouble" },
			-- {
			--     "<leader>stw",
			--     "<cmd>TroubleToggle workspace_diagnostics<cr>",
			--     desc = "Workspace Trouble",
			-- },
			{ "<leader>t", group = "Terminal", icon = { icon = "", color = "green" } },
			{
				"<leader>tT",
				"<cmd>startinsert | set norelativenumber | set nonumber | terminal<cr>",
				desc = "Vertical Terminal in a new Buffer",
			},
			{ "<leader>tc", "<cmd>CompilerOpen<cr>", desc = "Compiler File" },
			{
				"<leader>te",
				"<cmd>startinsert | split | resize 15 | set norelativenumber | set nonumber | terminal<cr>",
				desc = "bottom Terminal",
			},
			{ "<leader>tf", "<cmd>FTermToggle<cr>", desc = "Toggle Terminal" },
			{
				"<leader>tt",
				"<cmd>startinsert | tabnew | set norelativenumber | set nonumber | terminal<cr>",
				desc = "Terminal in a new Tab",
			},
			{ "<leader>v", group = "view fold", icon = { icon = "", color = "purple" } },
			{ "<leader>vl", "<cmd>loadview<cr>", desc = "Load View (apply fold)" },
			{ "<leader>vm", "<cmd>mkview<cr>", desc = "Make view (remember fold)" },
			{ "<leader>w", group = "Toggle other plugins" },
			{ "<leader>wC", group = "Colortils" },
			{ "<leader>wCa", "<cmd>Colortils gradient<CR>", desc = "Pick Colour on gradient" },
			{ "<leader>wCc", "<cmd>Colortils picker<CR>", desc = "Colour Picker" },
			{ "<leader>wCd", "<cmd>Colortils darken<CR>", desc = "Darken Colour" },
			{ "<leader>wCg", "<cmd>Colortils greyscale<CR>", desc = "Colour to greyscale" },
			{ "<leader>wCi", "<cmd>Colortils lighten<CR>", desc = "Lighten Colour" },
			{ "<leader>wCl", "<cmd>Colortils css list<CR>", desc = "List css colors" },
			{ "<leader>wI", "<cmd>SupermavenStop<CR>", desc = "No Codeium" },
			{ "<leader>wi", "<cmd>SupermavenStart<CR>", desc = "supermaven" },
			{ "<leader>wT", "<cmd>TransparentDisable<CR>", desc = "No Transparency" },
			{ "<leader>wa", "<cmd>lua require('asciitree').setup()<CR>", desc = "AsciiTree" },
			{ "<leader>wb", "<cmd>Block<CR>", desc = "Toggle Block" },
			{ "<leader>wc", "<cmd>CccPick<CR>", desc = "ColorPicker" },
			{ "<leader>wd", "<cmd>DBUIToggle<CR>", desc = "Database UI" },
			{ "<leader>we", "<cmd>Themery<CR>", desc = "Colorscheme picker" },
			{ "<leader>wf", "<cmd>FocusToggleBuffer<CR>", desc = "Toggle Focus split Buffers" },
			{
				"<leader>wg",
				'<cmd>set guicursor "n-v-c-sm:block,i-ci-ve:ver25-blinkwait300-blinkon200-blinkoff150,r-cr-o:hor20-blinkwait300-blinkon200-blinkoff150"<CR>',
				desc = "Set guicursor",
			},

			-- Builtin undo tree (Neovim 0.12+), loaded on first use
			{ "<leader>wh", "<cmd>packadd nvim.undotree | Undotree<CR>", desc = "Current File History" },
			{ "<leader>wm", "<cmd>MinimapToggle<CR>", desc = "MinMap" },
			{ "<leader>wl", group = "Calendar" },
			{ "<leader>wlc", "<cmd>Calendar<CR>", desc = "Open Calendar" },
			{ "<leader>wlo", "<cmd>Calendar -view=clock<CR>", desc = "Show Clock" },
			{ "<leader>wls", "<cmd>Calendar -view=year -split=vertical -width=27<CR>", desc = "Open Calendar Split" },
			{ "<leader>wld", "<cmd>Calendar -day<CR>", desc = "Open Calendar Day" },
			{ "<leader>wly", "<cmd>Calendar -year<CR>", desc = "Open Calendar year" },
			{ "<leader>wt", "<cmd>TransparentEnable<CR>", desc = "Transparency" },
			{ "<leader>wv", "<cmd>PencilToggle<CR>", desc = "vim-pencil" },
			{ "<leader>wz", "<cmd>lua Snacks.zen.zoom()<CR>", desc = "Snacks Zoom" },
			{ "<leader>z", group = "Lazy", icon = { icon = "󰒲", color = "blue" } },
			{ "<leader>za", "<cmd>Lazy show<cr>", desc = "Status" },
			{ "<leader>zc", "<cmd>Lazy check<cr>", desc = "Check" },
			{ "<leader>zi", "<cmd>Lazy install<cr>", desc = "Install" },
			{ "<leader>zs", "<cmd>Lazy sync<cr>", desc = "Sync" },
			{ "<leader>zu", "<cmd>Lazy update<cr>", desc = "Update" },
		},
	},
}
