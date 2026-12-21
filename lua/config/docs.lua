local M = {}

M.dirs = { "~/Documents", "~/Downloads", "~/Projects" }

local function existing_dirs()
	local dirs = {}
	for _, dir in ipairs(M.dirs) do
		local path = vim.fn.expand(dir)
		if vim.fn.isdirectory(path) == 1 then
			table.insert(dirs, path)
		end
	end
	return dirs
end

function M.find_docs()
	require("telescope.builtin").find_files({
		search_dirs = existing_dirs(),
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
end

function M.grep_docs()
	require("telescope.builtin").live_grep({
		search_dirs = existing_dirs(),
	})
end

function M.find_images()
	require("telescope.builtin").find_files({
		search_dirs = existing_dirs(),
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
			"-e",
			"png",
			"-e",
			"jpg",
			"-e",
			"jpeg",
			"-e",
			"gif",
			"-e",
			"webp",
			"-e",
			"bmp",
			"-e",
			"svg",
		},
	})
end

local function collect_headings(node, items)
	local kind = node:type()
	if kind == "atx_heading" or kind == "setext_heading" then
		local sr, _, er, _ = node:range()
		local lines = vim.api.nvim_buf_get_lines(0, sr, er + 1, false)
		local level, title
		if kind == "atx_heading" then
			local head = lines[1] or ""
			local marks = head:match("^%s*(#+)")
			level = marks and #marks or 1
			title = head:gsub("^%s*#+%s*", ""):gsub("%s+#+%s*$", "")
		else
			title = lines[1] or ""
			local underline = lines[#lines] or ""
			level = underline:match("^%s*=+%s*$") and 1 or 2
		end
		table.insert(items, { line = sr + 1, level = level, title = vim.trim(title) })
	end
	for child in node:iter_children() do
		collect_headings(child, items)
	end
end

function M.outline()
	if vim.bo.filetype == "ipynb" then
		vim.cmd("NotebookJumpToCell")
		return
	end
	local items = {}
	local ok, parser = pcall(vim.treesitter.get_parser, 0, "markdown")
	if ok and parser then
		local trees = parser:parse()
		if trees and trees[1] then
			collect_headings(trees[1]:root(), items)
		end
	end
	if #items == 0 then
		for i, line in ipairs(vim.api.nvim_buf_get_lines(0, 0, -1, false)) do
			local marks, title = line:match("^(#+)%s+(.+)$")
			if marks then
				table.insert(items, { line = i, level = #marks, title = title:gsub("%s+#+%s*$", "") })
			end
		end
	end
	if #items == 0 then
		vim.notify("No headings found", vim.log.levels.INFO)
		return
	end
	local actions = require("telescope.actions")
	local action_state = require("telescope.actions.state")
	local finders = require("telescope.finders")
	local pickers = require("telescope.pickers")
	local conf = require("telescope.config").values
	pickers
		.new({}, {
			prompt_title = "Outline",
			finder = finders.new_table({
				results = items,
				entry_maker = function(item)
					return {
						value = item,
						display = string.rep("  ", item.level - 1) .. item.title,
						ordinal = item.title,
						lnum = item.line,
					}
				end,
			}),
			sorter = conf.generic_sorter({}),
			attach_mappings = function(prompt_bufnr)
				actions.select_default:replace(function()
					local entry = action_state.get_selected_entry()
					actions.close(prompt_bufnr)
					if entry then
						vim.api.nvim_win_set_cursor(0, { entry.lnum, 0 })
						vim.cmd("normal! zz")
					end
				end)
				return true
			end,
		})
		:find()
end

local function scan_links(line)
	local links = {}
	local init = 1
	while true do
		local s, e = line:find("!?%[[^%]]*%]%([^%)]*%)", init)
		if not s then
			break
		end
		table.insert(links, { s = s, e = e, target = line:sub(s, e):match("%]%((.-)%)") })
		init = e + 1
	end
	init = 1
	while true do
		local s, e = line:find("%[%[[^%]]+%]%]", init)
		if not s then
			break
		end
		table.insert(links, { s = s, e = e, target = "wiki:" .. line:sub(s, e):match("%[%[(.-)%]%]") })
		init = e + 1
	end
	init = 1
	while true do
		local s, e = line:find("https?://[%w%-_=./%?#&%%~:@+]+", init)
		if not s then
			break
		end
		table.insert(links, { s = s, e = e, target = line:sub(s, e) })
		init = e + 1
	end
	return links
end

local function vault_root(start_dir)
	local dir = start_dir
	while dir and dir ~= "" do
		if vim.fn.isdirectory(vim.fs.joinpath(dir, ".obsidian")) == 1 then
			return dir
		end
		local parent = vim.fn.fnamemodify(dir, ":h")
		if parent == dir then
			break
		end
		dir = parent
	end
	return nil
end

local function open_wikilink(name)
	local clean = name:gsub("|.*$", ""):gsub("#.*$", "")
	local root = vault_root(vim.fn.expand("%:p:h"))
	if not root then
		vim.notify("No Obsidian vault found", vim.log.levels.WARN)
		return
	end
	local matches = vim.fn.globpath(root, "**/" .. clean .. ".md", false, true)
	local path = matches[1] or vim.fs.joinpath(root, clean .. ".md")
	if vim.fn.filereadable(path) == 1 then
		vim.cmd.edit(vim.fn.fnameescape(path))
	else
		vim.notify("Note not found: " .. clean, vim.log.levels.WARN)
	end
end

function M.open_link()
	local line = vim.api.nvim_get_current_line()
	local col = vim.api.nvim_win_get_cursor(0)[2] + 1
	local links = scan_links(line)
	if #links == 0 then
		vim.notify("No link under cursor", vim.log.levels.INFO)
		return
	end
	local chosen = links[1]
	local best = math.huge
	for _, link in ipairs(links) do
		local dist = 0
		if col < link.s then
			dist = link.s - col
		elseif col > link.e then
			dist = col - link.e
		end
		if dist < best then
			best = dist
			chosen = link
		end
	end
	local target = chosen.target
	if target:sub(1, 5) == "wiki:" then
		open_wikilink(target:sub(6))
		return
	end
	if target:match("^%a[%w+.-]*:") then
		vim.ui.open(target)
		return
	end
	target = target:gsub("#.*$", ""):gsub("^<", ""):gsub(">$", "")
	target = target:gsub("%%(%x%x)", function(hex)
		return string.char(tonumber(hex, 16))
	end)
	local path
	if target:match("^/") then
		path = target
	else
		path = vim.fs.joinpath(vim.fn.expand("%:p:h"), target)
	end
	if vim.fn.filereadable(path) == 1 then
		vim.cmd.edit(vim.fn.fnameescape(path))
	else
		vim.notify("File not found: " .. path, vim.log.levels.WARN)
	end
end

return M
