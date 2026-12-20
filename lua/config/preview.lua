local M = {}

local servers = {}

local function source_path()
	local path = vim.api.nvim_buf_get_name(0)
	if path == "" or vim.bo.buftype ~= "" then
		vim.notify("Buffer has no file", vim.log.levels.WARN)
		return nil
	end
	return vim.fn.fnamemodify(path, ":p")
end

local function free_port()
	local tcp = vim.uv.new_tcp()
	tcp:bind("127.0.0.1", 0)
	local port = tcp:getsockname().port
	tcp:close()
	return port
end

local function wait_ready(port)
	return vim.wait(5000, function()
		local res = vim.system({ "curl", "-sf", "-o", "/dev/null", ("http://127.0.0.1:%d/mtime"):format(port) }):wait()
		return res.code == 0
	end, 100)
end

function M.open()
	local src = source_path()
	if not src then
		return
	end
	local existing = servers[src]
	if existing then
		vim.ui.open(("http://127.0.0.1:%d/"):format(existing.port))
		return
	end
	local port = free_port()
	local script = vim.fs.joinpath(vim.fn.stdpath("config"), "scripts", "preview_server.py")
	local css = vim.fs.joinpath(vim.fn.stdpath("config"), "scripts", "preview.css")
	local job = vim.fn.jobstart({ "python3", script, src, tostring(port), css }, {
		on_exit = function()
			servers[src] = nil
		end,
	})
	if job <= 0 then
		vim.notify("Failed to start preview server", vim.log.levels.ERROR)
		return
	end
	servers[src] = { job = job, port = port }
	if not wait_ready(port) then
		vim.fn.jobstop(job)
		vim.notify("Preview server did not start", vim.log.levels.ERROR)
		return
	end
	vim.ui.open(("http://127.0.0.1:%d/"):format(port))
end

vim.api.nvim_create_autocmd("VimLeavePre", {
	callback = function()
		for _, server in pairs(servers) do
			vim.fn.jobstop(server.job)
		end
	end,
})

return M
