return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown", "ipynb" },
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
	opts = {
		overrides = {
			filetype = {
				ipynb = {
					anti_conceal = { enabled = false },
				},
			},
		},
	},
}
