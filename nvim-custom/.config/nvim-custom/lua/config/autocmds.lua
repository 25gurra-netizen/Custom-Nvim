-- General autocommands
-- Briefly highlight the text you just yanked
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("yank_highlight", { clear = true }),
    callback = function()
        vim.hl.on_yank({ higroup = "IncSearch", timeout = 200 })
    end,
})

-- Format on save, for any buffer whose LSP server can format
vim.api.nvim_create_autocmd("BufWritePre", {
    group = vim.api.nvim_create_augroup("format_on_save", { clear = true }),
    callback = function(args)
        local clients = vim.lsp.get_clients({ bufnr = args.buf, method = "textDocument/formatting" })
        if #clients > 0 then
            vim.lsp.buf.format({ bufnr = args.buf, timeout_ms = 2000 })
        end
    end,
})
