return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"saghen/blink.cmp",
	},
	config = function()
		local capabilities = require("blink.cmp").get_lsp_capabilities()

		local on_attach = function(_, bufnr)
			local map = vim.keymap.set
			map("n", "gd", vim.lsp.buf.definition, { buffer = bufnr, desc = "Go to definition" })
			map("n", "gD", vim.lsp.buf.declaration, { buffer = bufnr, desc = "Go to declaration" })
			map("n", "gi", vim.lsp.buf.implementation, { buffer = bufnr, desc = "Go to implementation" })
			map("n", "gr", require("telescope.builtin").lsp_references, { buffer = bufnr, desc = "Find references" })
			map("n", "K", vim.lsp.buf.hover, { buffer = bufnr, desc = "Hover documentation" })
			map("n", "<leader>rn", vim.lsp.buf.rename, { buffer = bufnr, desc = "Rename symbol" })
			map("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = bufnr, desc = "Code action" })
		end

		vim.lsp.config("*", {
			capabilities = capabilities,
			on_attach = on_attach,
		})

		vim.lsp.config("gopls", {
			settings = {
				gopls = {
					usePlaceholders = true,
					staticcheck = true,
				},
			},
		})

		require("mason-lspconfig").setup({
			ensure_installed = { "ty", "ruff", "gopls", "rust_analyzer" },
			automatic_enable = {
				exclude = { "rust_analyzer" },
			},
		})
	end,
}
