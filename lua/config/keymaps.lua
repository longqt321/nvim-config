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
map("n", "<C-b>", ":NvimTreeToggle<CR>", { desc = "Toggle file tree" })
map("n", "<C-f>", function()
	require("telescope.builtin").current_buffer_fuzzy_find()
end, { desc = "Search in current file" })
map("n", "<C-p>", ":Telescope find_files<CR>", { desc = "Find files" })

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
	require("config.docs").find_docs()
end, { desc = "Find markdown and notebooks" })
map("n", "<leader>fG", function()
	require("config.docs").grep_docs()
end, { desc = "Search text in documents" })
map("n", "<leader>mi", function()
	require("config.docs").find_images()
end, { desc = "Find and view image" })
map("n", "<leader>oh", function()
	require("config.docs").outline()
end, { desc = "Document outline" })
map("n", "<leader>ml", function()
	require("config.docs").open_link()
end, { desc = "Open link under cursor" })
map("n", "<leader>mr", ":RenderMarkdown toggle<CR>", { desc = "Toggle markdown render" })

-- Diagnostics
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics list" })

map("n", "<C-s>", "<cmd>update<CR>", { desc = "Save if changed" })
map("i", "<C-s>", "<cmd>update<CR>", { desc = "Save if changed" })
map("n", "<C-w>", "<cmd>bd<CR>", { desc = "Close buffer" })
map("n", "<Tab>", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<C-a>", "ggVG", { desc = "Select all" })
map("v", "<C-c>", '"+y', { desc = "Copy selection" })
map("x", "<C-v>", '"_dP', { desc = "Paste over selection" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>bo", function()
	local cur = vim.api.nvim_get_current_buf()
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if buf ~= cur and vim.api.nvim_buf_is_loaded(buf) then
			pcall(vim.api.nvim_buf_delete, buf, { force = false })
		end
	end
end, { desc = "Close other buffers" })
map("n", "<leader>mv", function()
	require("config.preview").open()
end, { desc = "Preview markdown/notebook in browser" })
map("i", "<C-v>", "<C-r>+", { desc = "Paste clipboard" })
map("n", "<leader>yp", function()
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	vim.notify("Copied: " .. path)
end, { desc = "Copy file path" })
map("n", "<leader>yn", function()
	local name = vim.fn.expand("%:t")
	vim.fn.setreg("+", name)
	vim.notify("Copied: " .. name)
end, { desc = "Copy file name" })
map("n", "<leader>yf", function()
	local content = table.concat(vim.fn.readfile(vim.fn.expand("%")), "\n")
	vim.fn.setreg("+", content)
	vim.notify("Copied whole file")
end, { desc = "Copy whole file" })
map("n", "<leader>rr", "<cmd>edit!<CR>", { desc = "Reload file from disk" })
map("n", "<leader>uw", function()
	vim.wo.wrap = not vim.wo.wrap
	vim.wo.linebreak = vim.wo.wrap
end, { desc = "Toggle wrap" })
