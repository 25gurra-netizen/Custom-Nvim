-- Easy knobs: change these and restart nvim
local default_scheme = "edge" -- "kanagawa" or "edge"
local kanagawa_variant = "dragon" -- "wave", "dragon" or "lotus"
local edge_style = "neon" -- "default", "aura" or "neon"

return {
	{
		"rebelot/kanagawa.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			if default_scheme == "kanagawa" then
				vim.cmd.colorscheme("kanagawa-" .. kanagawa_variant)
			end
		end,
	},
	{
		"sainnhe/edge",
		lazy = false,
		priority = 1000,
		init = function()
			vim.g.edge_style = edge_style
		end,
		config = function()
			if default_scheme == "edge" then
				vim.cmd.colorscheme("edge")
			end
		end,
	},
}
