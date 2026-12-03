-- Requires the tree-sitter CLI and a C compiler.
-- Use Neovim's bundled parsers where available (cpp also installs c).
local parsers = {
    "bash",
    "cpp",
    "diff",
    "gitcommit",
    "json",
    "luadoc",
    "python",
    "rust",
    "toml",
    "yaml",
}

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
        lazy = false, -- the main branch does not support lazy-loading
        config = function()
            -- Installs into stdpath("data")/site (prepended to rtp). No-op if
            -- everything is already present; runs asynchronously otherwise.
            require("nvim-treesitter").install(parsers)

            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("UserTreesitter", {}),
                callback = function(args)
                    -- Skip missing parsers; keep native filetype indentation.
                    pcall(vim.treesitter.start, args.buf)
                end,
            })
        end,
    },
}
