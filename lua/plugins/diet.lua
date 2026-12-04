return {
    -- Completion menu: manual trigger only (<C-space>)
    {
        "saghen/blink.cmp",
        opts = {
            completion = {
                menu = { auto_show = false },
                ghost_text = { enabled = false },
            },
            keymap = {
                ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
            },
        },
    },

    -- Trim snacks UI fluff while keeping your netrw setting

    {
        "neovim/nvim-lspconfig",
        opts = {
            inlay_hints = { enabled = false },
        },
    },
    -- Disabled UI plugins
    { "nvim-lualine/lualine.nvim", enabled = false },
}
