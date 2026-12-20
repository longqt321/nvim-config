local M = {}

local roots = {
	"~/.local/bin",
	"~/bin",
	"~/.config/hypr/scripts",
	"~/.config/fish/functions",
	"~/.config/fish/conf.d",
	"~/hnagents/scripts",
}

local function is_script(path)
	local name = vim.fn.fnamemodify(path, ":t")
	if name:match("%.sh$") or name:match("%.fish$") then
		return true
	end
	if name:match("%.") then
		return false
	end
	if vim.fn.executable(path) ~= 1 then
		return false
	end
	local first = vim.fn.readfile(path, "", 1)[1]
	return first ~= nil and first:match("^#!") ~= nil
end

function M.list()
	local results = {}
	for _, root in ipairs(roots) do
		local dir = vim.fn.expand(root)
		if vim.fn.isdirectory(dir) == 1 then
			for _, path in ipairs(vim.fn.glob(dir .. "/**/*", false, true)) do
				local name = vim.fn.fnamemodify(path, ":t")
				if vim.fn.isdirectory(path) == 0 and not name:match("%.pyc$") and is_script(path) then
					table.insert(results, path)
				end
			end
		end
	end
	table.sort(results)
	return results
end

function M.run(path)
	local cmd
	if path:match("%.fish$") then
		cmd = "fish " .. vim.fn.shellescape(path)
	elseif path:match("%.sh$") then
		cmd = "bash " .. vim.fn.shellescape(path)
	else
		cmd = vim.fn.shellescape(path)
	end
	require("toggleterm").exec(cmd, nil, nil, "float")
end

function M.picker()
	local actions = require("telescope.actions")
	local action_state = require("telescope.actions.state")
	local finders = require("telescope.finders")
	local pickers = require("telescope.pickers")
	local previewers = require("telescope.previewers")
	local conf = require("telescope.config").values

	pickers
		.new({}, {
			prompt_title = "Scripts & Tasks",
			finder = finders.new_table({
				results = M.list(),
				entry_maker = function(path)
					local rel = vim.fn.fnamemodify(path, ":~")
					return {
						value = path,
						display = rel,
						ordinal = rel,
						path = path,
					}
				end,
			}),
			sorter = conf.generic_sorter({}),
			previewer = previewers.vim_buffer_cat.new({}),
			attach_mappings = function(prompt_bufnr, map)
				actions.select_default:replace(function()
					local entry = action_state.get_selected_entry()
					actions.close(prompt_bufnr)
					if entry then
						vim.cmd.edit(vim.fn.fnameescape(entry.path))
					end
				end)
				map({ "i", "n" }, "<C-e>", function()
					local entry = action_state.get_selected_entry()
					if entry then
						actions.close(prompt_bufnr)
						M.run(entry.path)
					end
				end)
				return true
			end,
		})
		:find()
end

return M
