return {
    -- Colorscheme
    {
        "ellisonleao/gruvbox.nvim",
        priority = 1000,
        config = function()
            vim.cmd("colorscheme gruvbox")
        end,
    },

    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        lazy = false,
        opts = {
            options = {
                component_separators = { left = "", right = "" },
                section_separators = { left = "", right = "" },
            },
        },
    },

    -- Telescope (file search)
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        cmd = "Telescope",
        keys = {
            { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
            { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent Files" },
            { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live Grep" },
            { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
            { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help Tags" },
        },
    },

    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            spec = {
                { "<leader>c", group = "code" },
                { "<leader>f", group = "find" },
                { "<leader>g", group = "git" },
                -- Only lean.nvim maps here, so these only show up in Lean buffers
                { "<localleader>", group = "lean" },
                { "<localleader>d", group = "diff pins" },
            },
        },
    },

    -- Dashboard, indent guides and large-file handling
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        opts = {
            bigfile = { enabled = true },
            quickfile = { enabled = true },
            indent = { enabled = true },
            dashboard = {
                preset = {
                    header = [[
 ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
 ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
 ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
 ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
 ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
 ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
                    keys = {
                        {
                            icon = "\u{f067} ",
                            key = "e",
                            desc = "New File",
                            action = ":ene | startinsert",
                        },
                        {
                            icon = "\u{f1da} ",
                            key = "r",
                            desc = "Recent Files",
                            action = ":Telescope oldfiles",
                        },
                        {
                            icon = "\u{f002} ",
                            key = "f",
                            desc = "Find File",
                            action = ":Telescope find_files",
                        },
                        {
                            icon = "\u{f15c} ",
                            key = "g",
                            desc = "Find Text",
                            action = ":Telescope live_grep",
                        },
                        { icon = "\u{f0e7} ", key = "l", desc = "Lazy", action = ":Lazy" },
                        { icon = "\u{f011} ", key = "q", desc = "Quit", action = ":qa" },
                    },
                },
                sections = {
                    { section = "header" },
                    { section = "keys", gap = 1, padding = 1 },
                    { section = "startup" },
                    { text = "Be silly :3", align = "center", padding = 1 },
                },
            },
        },
    },

    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        keys = {
            { "<leader>gj", "<cmd>Gitsigns nav_hunk next<cr>", desc = "Next hunk" },
            { "<leader>gk", "<cmd>Gitsigns nav_hunk prev<cr>", desc = "Previous hunk" },
            { "<leader>gp", "<cmd>Gitsigns preview_hunk<cr>", desc = "Preview hunk" },
            { "<leader>gs", "<cmd>Gitsigns stage_hunk<cr>", desc = "Stage hunk" },
        },
        opts = {},
    },

    -- Colorize hex codes
    {
        "catgoose/nvim-colorizer.lua",
        event = { "BufReadPost", "BufNewFile" },
        opts = {},
    },
}
