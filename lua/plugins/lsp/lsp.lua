return {
    {
        "b0o/SchemaStore.nvim",
        lazy = true,
    },
    -- Flutter tools (native LSP, no nvim-lspconfig needed)
    -- {
    --     "akinsho/flutter-tools.nvim",
    --     ft = "dart",
    --     dependencies = {
    --         "mason-org/mason.nvim",
    --         "nvim-lua/plenary.nvim",
    --     },
    --     opts = {
    --         debugger = {
    --             enabled = true,
    --             run_via_dap = true,
    --         },
    --         lsp = {
    --             -- flutter-tools manages its own dartls / flutter LSP
    --             on_attach = function(client, bufnr)
    --                 -- Disable formatting from LSP in favour of conform.nvim
    --                 client.server_capabilities.documentFormattingProvider = false
    --                 client.server_capabilities.documentRangeFormattingProvider = false
    --             end,
    --         },
    --     },
    -- },

    -- Native Neovim 0.12 LSP configuration (no nvim-lspconfig)
    {
        dir = vim.fn.stdpath("config"),
        name = "lsp-config",
        lazy = false,
        dependencies = {
            "mason-org/mason.nvim",
            "b0o/SchemaStore.nvim",
        },
        config = function()
            -- Diagnostics
            vim.diagnostic.config({
                severity_sort = true,
                underline = true,
                update_in_insert = false,
                -- Message text is hidden inline; only the colored sign icon is shown in the
                -- statuscol (right after the line numbers). The message is shown in the float
                -- opened by <leader>lj / <leader>lk (see which-key.lua).
                virtual_text = false,
                signs = {
                    text = {
                        -- Glyphs come from config/icons.lua (error/warn/hint/info)
                        [vim.diagnostic.severity.ERROR] = require("config.icons").diagnostics.error,
                        [vim.diagnostic.severity.WARN] = require("config.icons").diagnostics.warn,
                        [vim.diagnostic.severity.HINT] = require("config.icons").diagnostics.hint,
                        [vim.diagnostic.severity.INFO] = require("config.icons").diagnostics.info,
                    },
                    -- Color of each icon follows DiagnosticSignError/Warn/Hint/Info
                    -- (red / yellow / purple / yellow in the current colorscheme).
                },
                float = {
                    border = "rounded",
                    source = "always",
                },
            })
            -- One sign per line (most severe icon + superscript count), see config/diagnostic-signs.lua
            require("config.diagnostic-signs").setup()

            -- LSP UI overrides (rounded borders)
            vim.lsp.handlers["textDocument/hover"] = function(err, result, ctx, config)
                config = config or {}
                config.border = "rounded"
                return vim.lsp.handlers.hover(err, result, ctx, config)
            end
            vim.lsp.handlers["textDocument/signatureHelp"] = function(err, result, ctx, config)
                config = config or {}
                config.border = "rounded"
                return vim.lsp.handlers.signature_help(err, result, ctx, config)
            end

            -- Helper: disable formatting from LSP (defer to conform.nvim)
            local function on_attach(client, _bufnr)
                client.server_capabilities.documentFormattingProvider = false
                client.server_capabilities.documentRangeFormattingProvider = false
            end

            -- Server configurations via vim.lsp.config()

            -- TypeScript / JavaScript
            vim.lsp.config("ts_ls", {
                cmd = { "typescript-language-server", "--stdio" },
                on_attach = on_attach,
                root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" },
                filetypes = {
                    "typescript",
                    "typescriptreact",
                    "typescript.tsx",
                    "javascript",
                    "javascriptreact",
                    "javascript.jsx",
                },
                settings = {
                    typescript = {
                        inlayHints = {
                            includeInlayParameterNameHints = "literal",
                            includeInlayFunctionParameterTypeHints = true,
                            includeInlayVariableTypeHints = false,
                            includeInlayPropertyDeclarationTypeHints = true,
                            includeInlayFunctionLikeReturnTypeHints = true,
                            includeInlayEnumMemberValueHints = true,
                        },
                    },
                    javascript = {
                        inlayHints = {
                            includeInlayParameterNameHints = "all",
                            includeInlayFunctionParameterTypeHints = true,
                            includeInlayVariableTypeHints = true,
                            includeInlayPropertyDeclarationTypeHints = true,
                            includeInlayFunctionLikeReturnTypeHints = true,
                            includeInlayEnumMemberValueHints = true,
                        },
                    },
                },
            })

            -- ty (Astral's Python language server). Installed with `uv tool install ty`, not Mason.
            -- It finds the project's `.venv` (or $VIRTUAL_ENV) on its own. Much faster than pyright
            -- on projects with pandas/numpy; to go back, enable "pyright" below instead of "ty".
            vim.lsp.config("ty", {
                cmd = { "ty", "server" },
                on_attach = on_attach,
                filetypes = { "python" },
                root_markers = { "pyproject.toml", "ty.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
            })

            -- ruff (Python linting and quick fixes; formatting stays in conform.nvim)
            vim.lsp.config("ruff", {
                cmd = { "ruff", "server" },
                on_attach = on_attach,
                filetypes = { "python" },
                root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
            })

            -- Pyright (kept as a fallback, not enabled)
            vim.lsp.config("pyright", {
                cmd = { "pyright-langserver", "--stdio" },
                on_attach = on_attach,
                filetypes = { "python" },
                root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
                -- Use the project's virtualenv (uv creates `.venv`) instead of the system python,
                -- so imports of the project's dependencies resolve. An activated $VIRTUAL_ENV wins.
                before_init = function(_, config)
                    local candidates = {}
                    local active = vim.env.VIRTUAL_ENV
                    if active and active ~= "" then
                        table.insert(candidates, active)
                    end
                    if config.root_dir then
                        table.insert(candidates, config.root_dir .. "/.venv")
                        table.insert(candidates, config.root_dir .. "/venv")
                    end
                    for _, venv in ipairs(candidates) do
                        local python = venv .. "/bin/python"
                        if vim.uv.fs_stat(python) then
                            -- Mutate in place: the client already holds a reference to this table.
                            config.settings = config.settings or {}
                            config.settings.python = config.settings.python or {}
                            config.settings.python.pythonPath = python
                            return
                        end
                    end
                end,
                settings = {
                    python = {
                        analysis = {
                            typeCheckingMode = "basic",
                            autoSearchPaths = true,
                            useLibraryCodeForTypes = true,
                            diagnosticMode = "workspace",
                        },
                    },
                },
            })

            -- Lua
            vim.lsp.config("lua_ls", {
                cmd = { "lua-language-server" },
                on_attach = on_attach,
                filetypes = { "lua" },
                root_markers = { ".luarc.json", ".luarc.jsonc", ".luacheckrc", ".stylua.toml", "stylua.toml", ".git" },
                settings = {
                    Lua = {
                        workspace = {
                            checkThirdParty = false,
                            -- Neovim's own API; plugin libraries are added on demand by lazydev.nvim
                            library = {
                                vim.env.VIMRUNTIME,
                                "/usr/share/hypr/stubs/", -- Hyprland Configuration
                            },
                        },
                        diagnostics = {
                            globals = { "vim" },
                        },
                        completion = {
                            callSnippet = "Replace",
                        },
                        telemetry = { enable = false },
                    },
                },
            })

            -- JSON (SchemaStore)
            vim.lsp.config("jsonls", {
                cmd = { "vscode-json-language-server", "--stdio" },
                on_attach = on_attach,
                filetypes = { "json", "jsonc" },
                root_markers = { ".git" },
                settings = {
                    json = {
                        schemas = require("schemastore").json.schemas(),
                        validate = { enable = true },
                    },
                },
            })

            -- YAML (SchemaStore)
            vim.lsp.config("yamlls", {
                cmd = { "yaml-language-server", "--stdio" },
                on_attach = on_attach,
                filetypes = { "yaml", "yaml.docker-compose" },
                root_markers = { ".git" },
                settings = {
                    yaml = {
                        schemaStore = {
                            -- disable built-in schemaStore; we use SchemaStore.nvim
                            enable = false,
                            url = "",
                        },
                        schemas = require("schemastore").yaml.schemas(),
                        validate = true,
                        completion = true,
                        hover = true,
                    },
                },
            })

            -- BASH
            vim.lsp.config("bash-language-server", {
                cmd = { "bash-language-server", "start" },
                on_attach = on_attach,
                filetypes = { "bash", "sh", "zsh" },
                -- root_markers = { ".luarc.json", ".luarc.jsonc", ".luacheckrc", ".stylua.toml", "stylua.toml", ".git" },
                settings = {
                    bashIde = {
                        globPattern = "*@(.sh|.inc|.bash|.command)",
                    },
                },
            })

            -- PHP
            vim.lsp.config("phpactor", {
                cmd = { "phpactor", "language-server" },
                on_attach = on_attach,
                filetypes = { "php", "blade" },
                root_markers = { ".git", "composer.json", ".phpactor.json", ".phpactor.yml" },
                settings = {
                    bashIde = {
                        globPattern = "*@(.sh|.inc|.bash|.command)",
                    },
                },
            })

            -- JAVA
            -- vim.lsp.config("jdtls", {
            -- 	cmd = { "jdtls" },
            -- 	on_attach = on_attach,
            -- 	filetypes = { "java" },
            -- 	root_markers = {
            -- 		{ "mvnw", "gradlew", "settings.gradle", "settings.gradle.kts", ".git" },
            -- 		{ "build.xml", "pom.xml", "build.gradle", "build.gradle.kts" },
            -- 	},
            -- 	settings = {
            -- 		bashIde = {
            -- 			globPattern = "*@(.sh|.inc|.bash|.command)",
            -- 		},
            -- 	},
            -- })

            -- Simple servers
            local simple_servers = {
                html = { cmd = { "vscode-html-language-server", "--stdio" }, filetypes = { "html", "templ" } },
                cssls = {
                    cmd = { "vscode-css-language-server", "--stdio" },
                    filetypes = { "css", "scss", "less" },
                    init_options = { provideFormatter = true },
                    {
                        css = {
                            validate = true,
                        },
                        less = {
                            validate = true,
                        },
                        scss = {
                            validate = true,
                        },
                    },
                },
                cssmodules_ls = {
                    cmd = { "cssmodules-language-server" },
                    filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
                },
                taplo = { cmd = { "taplo", "lsp", "stdio" }, filetypes = { "toml" } },
                marksman = { cmd = { "marksman", "server" }, filetypes = { "markdown", "markdown.mdx" } },
                dockerls = { cmd = { "docker-langserver", "--stdio" }, filetypes = { "dockerfile" } },
                docker_compose_language_service = {
                    cmd = { "docker-compose-langserver", "--stdio" },
                    filetypes = { "yaml.docker-compose" },
                },
                emmet_ls = {
                    cmd = { "emmet-ls", "--stdio" },
                    filetypes = {
                        "astro",
                        "css",
                        "eruby",
                        "html",
                        "htmlangular",
                        "htmldjango",
                        "javascriptreact",
                        "less",
                        "pug",
                        "sass",
                        "scss",
                        "svelte",
                        "templ",
                        "typescriptreact",
                        "vue",
                        "php",
                        "blade",
                    },
                },
            }
            for server, cfg in pairs(simple_servers) do
                cfg.on_attach = on_attach
                cfg.root_markers = cfg.root_markers or { ".git" }
                vim.lsp.config(server, cfg)
            end

            -- C / C++
            vim.lsp.config("clangd", {
                cmd = { "clangd" },
                filetypes = { "c", "cpp" },
                root_markers = { "compile_commands.json", "compile_flags.txt", ".clangd", ".git" },
                workspace_required = false,
            })

            -- ── Enable all servers ──────────────────────────────────────────────────
            vim.lsp.enable({
                "clangd",
                "emmet_ls",
                "ts_ls",
                "ty", -- Python (was "pyright")
                "lua_ls",
                "jsonls",
                "yamlls",
                "html",
                "cssls",
                "cssmodules_ls",
                "taplo",
                "marksman",
                "dockerls",
                "docker_compose_language_service",
                "ruff",
                "bash-language-server",
                "phpactor",
            })
        end,
    },
    {
        "r4ppz/lspeek.nvim",
        opts = {
            window = {
                width = 70,
                height = 15,
                border = "single", -- double | rounded | solid | shadow

                -- Window-local options applied to the preview window.
                win_opts = {
                    -- Examples:
                    -- signcolumn = "yes",
                    -- number = true,
                    -- relativenumber = true,
                },
            },

            -- Limits the number of stacked preview windows.
            stack_limit = 5,

            -- LSP can return multiple definitions
            -- (e.g., overloaded functions or multiple clients).
            -- false = open vim.ui.select to pick one (pairs well with a picker plugin).
            -- true  = skip the picker and preview the first result.
            select_first = false,

            -- Keymaps available inside the preview window.
            keymaps = {
                close = "q", -- close preview
                split = "s", -- open target in horizontal split
                vsplit = "v", -- open target in vertical split
                enter = "<CR>", -- open target in current window
                tab = "t", -- open target in new tab
                prev = "[", -- go to previous preview
                next = "]", -- go to next preview
            },
        },

        -- keys = {
        --     {
        --         "gD",
        --         function()
        --             require("lspeek").peek_definition()
        --         end,
        --         desc = "Peek Definition (lspeek)",
        --     },
        --     {
        --         "gT",
        --         function()
        --             require("lspeek").peek_type_definition()
        --         end,
        --         desc = "Peek Type Definition (lspeek)",
        --     },
        -- },
    },
}
