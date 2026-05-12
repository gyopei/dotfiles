return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	lazy = false,

	opts = {
		transparent_background = true,
		float = { transparent = true },
	},

	config = function(_, opts)
		require("catppuccin").setup(opts)
		vim.opt.termguicolors = true
		vim.cmd.colorscheme("catppuccin-nvim")
	end,
}
