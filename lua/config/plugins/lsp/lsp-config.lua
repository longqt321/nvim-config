return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"hrsh7th/cmp-nvim-lsp",
	},
	config = function()
		local capabilities = require("cmp_nvim_lsp").default_capabilities()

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

		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					diagnostics = { globals = { "vim" } },
				},
			},
		})

		require("mason-lspconfig").setup({
			ensure_installed = { "lua_ls", "clangd", "pyright", "gopls", "bashls" },
		})
	end,
}
