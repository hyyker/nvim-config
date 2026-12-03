return {
    -- Completion
    {
        "saghen/blink.cmp",
        version = "1.*", -- tagged release ships a prebuilt fuzzy-matcher binary
        -- Not lazy-loaded: blink registers its LSP capabilities for every server
        -- via vim.lsp.config("*") when it loads, and that must happen before the
        -- first language server starts (blink defers its own heavy work anyway).
        lazy = false,
        dependencies = { "rafamadriz/friendly-snippets" },
        opts = {
            keymap = {
                preset = "none",
                ["<C-space>"] = { "show", "hide" },
                ["<CR>"] = { "accept", "fallback" },
                ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
                ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
                ["<C-e>"] = { "cancel", "fallback" },
            },
            completion = {
                documentation = { auto_show = true, auto_show_delay_ms = 200 },
                menu = {
                    draw = {
                        columns = {
                            { "label", "label_description", gap = 1 },
                            { "kind_icon", "kind", gap = 1 },
                        },
                    },
                },
            },
            signature = { enabled = true },
            sources = {
                default = { "lsp", "path", "snippets", "lazydev", "buffer" },
                providers = {
                    lazydev = {
                        name = "LazyDev",
                        module = "lazydev.integrations.blink",
                        score_offset = 100, -- outrank LSP for lua config editing
                    },
                },
            },
        },
    },

    -- Conform for formatting
    {
        "stevearc/conform.nvim",
        event = { "BufWritePre" },
        cmd = { "ConformInfo", "FormatDisable", "FormatEnable" },
        keys = {
            {
                "<leader>cf",
                function()
                    require("conform").format({ async = true, lsp_format = "fallback" })
                end,
                mode = { "n", "x" }, -- not "": that would include Select mode (snippet placeholders)
                desc = "Format buffer or selection",
            },
        },
        opts = {
            formatters_by_ft = {
                lua = { "stylua" },
                python = { "ruff_organize_imports", "ruff_format" },
                c = { "clang-format" },
                cpp = { "clang-format" },
                rust = { "rustfmt" },
            },
            -- Format on save unless disabled globally (:FormatDisable) or for
            -- the current buffer only (:FormatDisable!).
            format_on_save = function(bufnr)
                if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
                    return
                end
                return { timeout_ms = 500, lsp_format = "fallback" }
            end,
        },
        config = function(_, opts)
            require("conform").setup(opts)

            vim.api.nvim_create_user_command("FormatDisable", function(args)
                if args.bang then
                    vim.b.disable_autoformat = true
                else
                    vim.g.disable_autoformat = true
                end
            end, { desc = "Disable format-on-save (! = this buffer only)", bang = true })

            vim.api.nvim_create_user_command("FormatEnable", function()
                vim.b.disable_autoformat = false
                vim.g.disable_autoformat = false
            end, { desc = "Re-enable format-on-save" })
        end,
    },

    -- Autopairs (Automatically close brackets)
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        opts = {},
    },
}
