return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        -- Parsers to install (skips ones already installed)
        require("nvim-treesitter").install({
            "lua", "vim", "vimdoc", "query",
            "markdown", "markdown_inline",
            "latex", "bash", "python", "json", "yaml", "toml", "c",
        })

        -- Highlighting and indentation are turned on per filetype
        vim.api.nvim_create_autocmd("FileType", {
            pattern = {
                "lua", "vim", "help", "query", "markdown",
                "sh", "python", "json", "yaml", "toml", "c",
            },
            callback = function()
                vim.treesitter.start()
                vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end,
        })
    end,
}
