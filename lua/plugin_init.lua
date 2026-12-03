-- Bootstrap lazy installer
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    local output = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
    if vim.v.shell_error ~= 0 then
        error("Failed to install lazy.nvim. Check Git and network access.\n" .. output)
    end
end
vim.opt.rtp:prepend(lazypath)

-- Load plugins
require("lazy").setup({
    spec = { { import = "plugins" } },
    install = { colorscheme = { "gruvbox" } },
    -- Nothing here needs luarocks; this silences the hererocks checkhealth error
    rocks = { enabled = false },
})
