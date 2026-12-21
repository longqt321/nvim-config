return {
	"ray-x/go.nvim",
	dependencies = {
		"ray-x/guihua.lua",
		"neovim/nvim-lspconfig",
		"nvim-treesitter/nvim-treesitter",
	},
	opts = {
		lsp_cfg = false,
		lsp_keymaps = false,
	},
	config = function(_, opts)
		require("go").setup(opts)
	end,
	ft = { "go", "gomod" },
}
