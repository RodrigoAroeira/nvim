-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here
-- Highlight yanked text
vim.api.nvim_create_augroup("highlight_yank", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
    group = "highlight_yank",
    callback = function()
        vim.highlight.on_yank()
    end,
    pattern = "*",
})

vim.api.nvim_create_autocmd("User", {
    pattern = "VeryLazy",
    callback = function()
        -- Runs after LazyVim's keymaps, autocmds, and VeryLazy plugins
        vim.diagnostic.enable(false)
        vim.lsp.inlay_hint.enable(false)
    end,
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        vim.schedule(function()
            -- Runs after LazyVim/nvim-lspconfig finishes setting buffer-local LSP keymaps/options
            vim.lsp.inlay_hint.enable(false, { bufnr = ev.buf })
            -- Example: delete or overwrite an LSP buffer mapping LazyVim set
            -- pcall(vim.keymap.del, "n", "K", { buffer = ev.buf })
        end)
    end,
})
