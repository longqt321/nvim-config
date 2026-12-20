local M = {}

local out_dir = vim.fs.joinpath(vim.fn.stdpath("cache"), "nvim-preview")

local function source_path()
	local path = vim.api.nvim_buf_get_name(0)
	if path == "" or vim.bo.buftype ~= "" then
		vim.notify("Buffer has no file", vim.log.levels.WARN)
		return nil
	end
	return vim.fn.fnamemodify(path, ":p")
end

local function run(cmd)
	local res = vim.system(cmd, { text = true }):wait()
	if res.code ~= 0 then
		local msg = res.stderr ~= "" and res.stderr or res.stdout
		vim.notify(vim.trim(msg or "Conversion failed"), vim.log.levels.ERROR)
		return false
	end
	return true
end

function M.convert()
	local src = source_path()
	if not src then
		return nil
	end
	vim.fn.mkdir(out_dir, "p")
	local base = vim.fn.fnamemodify(src, ":t:r")
	local out = vim.fs.joinpath(out_dir, base .. ".html")
	local ok
	if vim.bo.filetype == "ipynb" or src:match("%.ipynb$") then
		ok = run({
			"jupyter",
			"nbconvert",
			"--to",
			"html",
			"--output-dir",
			out_dir,
			"--output",
			base .. ".html",
			src,
		})
	else
		local css = vim.fs.joinpath(vim.fn.stdpath("config"), "scripts", "preview.css")
		ok = run({
			"pandoc",
			src,
			"--standalone",
			"--math-method=mathjax",
			"--css",
			css,
			"--embed-resources",
			"-o",
			out,
		})
	end
	return ok and out or nil
end

function M.open()
	local out = M.convert()
	if out then
		vim.ui.open(out)
	end
end

return M
