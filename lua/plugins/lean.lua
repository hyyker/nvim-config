-- Lean 4: infoview, unicode abbreviations (\a -> α, \to -> →), goal markers and
-- the language server. lean.nvim ships and enables its own `leanls` config, which
-- runs `lake serve` from the project's elan toolchain.
return {
    {
        "Julian/lean.nvim",
        event = { "BufReadPre *.lean", "BufNewFile *.lean" },
        -- lean.nvim has no setup(); it reads vim.g.lean_config when it loads.
        init = function()
            ---@type lean.Config
            vim.g.lean_config = {
                mappings = true, -- <LocalLeader>i infoview, <LocalLeader>r restart file, K hover, ...
            }
        end,
        config = function()
            -- Find elan's `lake` / `lean` even if Neovim was started without them
            -- on $PATH (e.g. from a shell that doesn't source elan's env file).
            local elan_bin =
                vim.fs.joinpath(vim.env.ELAN_HOME or vim.fs.normalize("~/.elan"), "bin")
            if vim.fn.executable("lake") == 0 and vim.uv.fs_stat(elan_bin) then
                vim.env.PATH = elan_bin .. ":" .. vim.env.PATH
            end

            -- Lean elaborates as you type, so keep its diagnostics current in
            -- insert mode too (only for leanls; other servers keep the default).
            vim.lsp.config("leanls", {
                on_attach = function(client)
                    local ns = vim.lsp.diagnostic.get_namespace(client.id)
                    vim.diagnostic.config({ update_in_insert = true }, ns)
                end,
            })
        end,
    },
}
