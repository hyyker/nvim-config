-- Language servers to enable, each with the settings layered on top of
-- nvim-lspconfig's defaults (cmd, filetypes, root markers).
-- rust-analyzer comes from rustup, the rest are installed by Mason (mason.lua).
-- leanls is set up in lean.lua, since lean.nvim ships and enables it itself.
local servers = {
    -- clangd logs every request to stderr by default, and Neovim records
    -- server stderr in lsp.log as ERROR. This keeps the log usable.
    clangd = {
        cmd = { "clangd", "--log=error" },
    },

    lua_ls = {
        settings = {
            Lua = {
                runtime = { version = "LuaJIT" },
                telemetry = { enable = false },
            },
        },
    },

    -- pyright handles types; ruff handles linting and import sorting.
    pyright = {
        settings = {
            pyright = { disableOrganizeImports = true },
        },
    },
    ruff = {
        on_attach = function(client)
            client.server_capabilities.hoverProvider = false -- let pyright hover
        end,
    },

    rust_analyzer = {
        settings = {
            ["rust-analyzer"] = {
                imports = { granularity = { group = "module" }, prefix = "self" },
                cargo = { buildScripts = { enable = true } },
                procMacro = { enable = true },
                checkOnSave = true,
                check = { command = "clippy" },
            },
        },
    },
}

return {
    -- Lua LS support for editing this config (types for vim.*, lazy, etc.)
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            },
        },
    },

    -- blink.cmp adds its completion capabilities to every server through
    -- vim.lsp.config("*"), so they don't need to be passed here.
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        config = function()
            for name, config in pairs(servers) do
                vim.lsp.config(name, config)
            end
            vim.lsp.enable(vim.tbl_keys(servers))

            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("UserLspConfig", {}),
                callback = function(ev)
                    local client = vim.lsp.get_client_by_id(ev.data.client_id)
                    local function map(lhs, rhs, desc)
                        vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
                    end

                    -- Neovim already maps grn / gra / grr / gri / K / [d / ]d.
                    map("gd", vim.lsp.buf.definition, "Go to definition")
                    map("gD", vim.lsp.buf.declaration, "Go to declaration")
                    map("<leader>cd", vim.diagnostic.open_float, "Line diagnostics")
                    map("<leader>ca", vim.lsp.buf.code_action, "Code action")
                    map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")

                    -- Inlay hints: on where supported, with a toggle
                    if client and client:supports_method("textDocument/inlayHint") then
                        vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
                        map("<leader>ch", function()
                            local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
                            vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
                        end, "Toggle inlay hints")
                    end
                end,
            })
        end,
    },
}
