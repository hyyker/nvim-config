return {
    -- Mason manages language servers and formatters.
    {
        "mason-org/mason.nvim",
        lazy = false,
        opts = {},
    },

    -- Auto-installer for language servers and CLI tools (formatters / linters).
    -- rust-analyzer and rustfmt are deliberately absent: rustup manages them.
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        lazy = false,
        dependencies = { "mason-org/mason.nvim" },
        opts = {
            ensure_installed = {
                -- Language servers
                "clangd",
                "pyright",
                "ruff",
                "lua-language-server",
                -- Formatters
                "stylua",
                "clang-format",
            },
        },
    },
}
