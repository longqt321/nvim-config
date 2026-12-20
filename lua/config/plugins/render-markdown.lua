return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown", "ipynb" },
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
	opts = {
		latex = {
			converter = {
				vim.fs.joinpath(vim.fn.stdpath("config"), "scripts", "latex2text"),
				"latex2text",
			},
		},
		overrides = {
			filetype = {
				ipynb = {
					anti_conceal = { enabled = false },
				},
			},
		},
	},
}
