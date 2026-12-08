return {
    { --#### RUST LANGUAGE ####
        "mrcjkb/rustaceanvim",
        -- version = "^6",
        ft = { "rust" },
        config = function()
            vim.g.rustaceanvim = {
                server = {
                    default_settings = {
                        ["rust-analyzer"] = {
                            cargo = {
                                allFeatures = true,
                            },
                        },
                    },
                },
            }
        end,
    },
    {
        "Saecki/crates.nvim",
        ft = { "rust", "toml" },
        tag = "stable",
        config = function()
            local crates = require("crates")
            crates.setup({
                -- Completion through crates.nvim's in-process LSP (works with blink.cmp's lsp source).
                -- The old nvim-cmp source is off now that nvim-cmp is disabled.
                lsp = {
                    enabled = true,
                    completion = true,
                },
                completion = {
                    cmp = { enabled = false },
                },
            })
            crates.show()
        end,
    }
}
