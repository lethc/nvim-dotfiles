-- blink.cmp: default completion engine.
-- nvim-cmp (lsp/cmp.lua) and its cmp-* plugins are still installed but disabled (`enabled = false`
-- there), so going back is just flipping the two `enabled` flags.
--
-- Equivalents of the old nvim-cmp setup:
--   cmp-nvim-lsp / cmp-buffer / cmp-async-path / cmp-cmdline / cmp_luasnip  -> built-in sources
--   cmp-nvim-lua                       -> lazydev.nvim (Neovim API completion through lua_ls)
--   vim-dadbod-completion              -> its own blink module (sql filetypes)
--   cmp-nerdfont                       -> blink-nerdfont.nvim
--   crates.nvim cmp source             -> crates.nvim in-process LSP (see lsp/rust.lua)
--   lspkind / tailwindcss-colorizer    -> blink's own kind icons
return {
    "saghen/blink.cmp",
    version = "*",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = {
        "saghen/blink.lib",
        {
            "L3MON4D3/LuaSnip",
            dependencies = { "rafamadriz/friendly-snippets" },
        },
        "MahanRahmati/blink-nerdfont.nvim",
        {
            "folke/lazydev.nvim",
            ft = "lua",
            opts = {
                library = {
                    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
                },
            },
        },
        {
            "kristijanhusak/vim-dadbod-completion",
            ft = { "sql", "mysql", "plsql" },
        },
    },
    config = function()
        -- Snippet loaders (they used to run in nvim-cmp's config)
        require("luasnip.loaders.from_lua").lazy_load()
        require("luasnip.loaders.from_vscode").lazy_load()
        require("luasnip.loaders.from_vscode").lazy_load({ paths = vim.fn.stdpath("config") .. "/snippets/vscode" })

        require("blink.cmp").setup({
            fuzzy = {
                implementation = "prefer_rust",
            },

            -- ── Appearance ────────────────────────────────────────────────────────
            appearance = {
                use_nvim_cmp_as_default = false,
                nerd_font_variant = "mono",
            },

            -- ── Keymaps (same behaviour as the old nvim-cmp mapping) ──────────────
            keymap = {
                preset = "none",
                ["<Down>"] = { "select_next", "fallback" },
                ["<Up>"] = { "select_prev", "fallback" },
                ["<C-d>"] = { "scroll_documentation_down", "fallback" },
                ["<C-u>"] = { "scroll_documentation_up", "fallback" },
                ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
                ["<C-e>"] = { "hide", "fallback" },
                -- Only confirms an item you explicitly selected (nvim-cmp: confirm({ select = false }))
                ["<CR>"] = { "accept", "fallback" },
                ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
                ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
            },

            -- ── Completion ────────────────────────────────────────────────────────
            completion = {
                list = {
                    -- Do not auto-select the first item, so <CR> inserts a newline unless you picked one.
                    selection = { preselect = false, auto_insert = false },
                },
                accept = {
                    auto_brackets = { enabled = true },
                },
                documentation = {
                    auto_show = true,
                    window = { border = "rounded" },
                },
                menu = {
                    border = "rounded",
                    auto_show = true,
                    draw = {
                        -- Color the label text of LSP items with treesitter (functions, types, keywords...)
                        treesitter = { "lsp" },
                        columns = {
                            { "kind_icon" },
                            { "label", "label_description", gap = 1 },
                            { "kind" },
                        },
                    },
                },
                ghost_text = {
                    enabled = false,
                },
            },

            -- ── Sources ───────────────────────────────────────────────────────────
            sources = {
                default = { "lsp", "path", "snippets", "buffer", "nerdfont" },
                per_filetype = {
                    lua = { inherit_defaults = true, "lazydev" },
                    sql = { inherit_defaults = true, "dadbod" },
                    mysql = { inherit_defaults = true, "dadbod" },
                    plsql = { inherit_defaults = true, "dadbod" },
                },
                providers = {
                    lazydev = {
                        name = "LazyDev",
                        module = "lazydev.integrations.blink",
                        score_offset = 100, -- show Neovim API items first
                    },
                    dadbod = {
                        name = "Dadbod",
                        module = "vim_dadbod_completion.blink",
                    },
                    nerdfont = {
                        name = "Nerd Fonts",
                        module = "blink-nerdfont",
                        score_offset = 15,
                        opts = { insert = true },
                    },
                },
            },

            -- ── Command line (replaces cmp-cmdline) ──────────────────────────────
            cmdline = {
                enabled = true,
                keymap = { preset = "cmdline" },
                completion = {
                    menu = { auto_show = true },
                },
            },

            snippets = {
                preset = "luasnip",
            },
        })
    end,
}
