return {
	"williamboman/mason.nvim",
	dependencies = {
		"WhoIsSethDaniel/mason-tool-installer.nvim", -- Plugin mới để auto-install
	},
	config = function()
		require("mason").setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		})
		require("mason-tool-installer").setup({
			ensure_installed = {
				"ty",
				"ruff",
				"gopls",
				"rust-analyzer",
				"gofumpt",
				"goimports",
				"tree-sitter-cli",
			},

			-- Tự động cài đặt khi mở Neovim
			auto_update = false,
			run_on_start = true,
		})
	end,
}
