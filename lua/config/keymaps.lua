-- Leader key
vim.g.mapleader = " "
local map = vim.keymap.set

-- Global map
map("n", "ww", ":w<CR>", { desc = "Save file" })
map("n", "qq", ":q<CR>", { desc = "Quit" })
map("n", "<leader>wa", ":wa<CR>", { desc = "Write all" })
map("i", "<F12>", "<Esc>", { desc = "Escape" })
map("i", "<jk>", "<Esc>", { desc = "Escape" })
-- Move between windows
map("n", "<C-h>", "<C-w>h", {})
map("n", "<C-j>", "<C-w>j", {})
map("n", "<C-k>", "<C-w>k", {})
map("n", "<C-l>", "<C-w>l", {})

-- Split windows
map("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
map("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
map("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" })
map("n", "<leader>sx", ":close<CR>", { desc = "Close current split" })
-- Resize windows
map("n", "<C-Up>", ":resize +2<CR>")
map("n", "<C-Down>", ":resize -2<CR>")
map("n", "<C-Left>", ":vertical resize -2<CR>")
map("n", "<C-Right>", ":vertical resize +2<CR>")

-- Better indenting (keep selection)
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Move selected lines up/down
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Nvimtree map
map("n", "<C-f>", ":NvimTreeOpen<CR>", {})

-- Telescope map
map("n", "<leader>ff", ":Telescope find_files<CR>", { desc = "Telescope find files" })
map("n", "<leader>fg", ":Telescope live_grep<CR>", { desc = "Telescope live grep" })
map("n", "<leader>fb", ":Telescope buffers<CR>", { desc = "Telescope buffers" })
map("n", "<leader>fh", ":Telescope help_tags<CR>", { desc = "Telescope help tags" })
map("n", "<leader>fc", ":Telescope current_buffer_tags<CR>", { desc = "Tags in current buffer" })
map("n", "<leader>fs", function()
	require("config.scripts").picker()
end, { desc = "Scripts and tasks" })
map("n", "<leader>fo", ":Telescope oldfiles<CR>", { desc = "Telescope recent files" })
map("n", "<leader>fF", function()
	require("telescope.builtin").find_files({
		cwd = vim.fn.expand("~"),
		hidden = true,
		file_ignore_patterns = { "^%.git/", "node_modules", "__pycache__", "^%.cache/", "^%.local/", "^%.cargo/" },
	})
end, { desc = "Find files in home" })
map("n", "<leader>fm", function()
	require("telescope.builtin").find_files({
		search_dirs = { "~/Documents", "~/Downloads", "~/Projects" },
		hidden = true,
		find_command = {
			"fd",
			"--type",
			"f",
			"--hidden",
			"--follow",
			"--color=never",
			"--exclude",
			".git",
			"--exclude",
			"node_modules",
			"--exclude",
			"__pycache__",
			"-e",
			"md",
			"-e",
			"ipynb",
		},
	})
end, { desc = "Find markdown and notebooks" })
map("n", "<leader>mr", ":RenderMarkdown toggle<CR>", { desc = "Toggle markdown render" })

-- Diagnostics
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics list" })
