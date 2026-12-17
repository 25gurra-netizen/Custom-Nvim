-- Name(s) of the LSP server(s) attached to the current buffer
local function lsp_servers()
    local names = {}
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
        table.insert(names, client.name)
    end
    if #names == 0 then
        return ""
    end
    return vim.fn.nr2char(0xF0169) .. " " .. table.concat(names, ", ")
end

return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    opts = {
        options = {
            theme = "auto",                                 -- follows the active colorscheme
            globalstatus = true,                            -- one statusline, matches laststatus = 3
            component_separators = { left = "|", right = "|" },
            section_separators = { left = "", right = "" }, -- plain boxes
        },
        sections = {
            lualine_a = { "mode" },
            lualine_b = { "branch", "diff" },
            lualine_c = { "filename" },
            lualine_x = { lsp_servers, "diagnostics", "encoding" },
            lualine_y = { "filetype" },
            lualine_z = { "location", "progress" },
        },
    },
}
