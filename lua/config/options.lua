-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
-- UI tweaks
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.wrap = false
-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- Not sure what these do - chatGPT recommended
-- vim.g.loaded_netrw = 1
-- vim.g.loaded_netrwPlugin = 1
-- Persistent Undo: Giữ lịch sử undo sau khi save hoặc tắt máy
vim.opt.undofile = true
vim.opt.undodir = vim.fn.stdpath("state") .. "/undo"

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "markdown", "ipynb" },
	callback = function()
		vim.wo.wrap = true
		vim.wo.linebreak = true
	end,
})
