-- Minimal on-demand loading for plugins registered with `vim.pack.add(..., { load = false })`.
-- A loader packadds its plugins and runs setup exactly once; triggers call it.
local M = {}

---@param plugins string[] plugin names (vim.pack spec names) to packadd, in order
---@param setup? fun()
---@return fun() load idempotent loader
function M.loader(plugins, setup)
	local loaded = false
	return function()
		if loaded then
			return
		end
		loaded = true
		for _, name in ipairs(plugins) do
			vim.cmd.packadd(name)
		end
		if setup then
			setup()
		end
	end
end

--- Stub user commands that load the plugin, then re-run the command.
---@param names string[]
---@param load fun()
function M.cmd(names, load)
	for _, name in ipairs(names) do
		vim.api.nvim_create_user_command(name, function(ev)
			for _, n in ipairs(names) do
				pcall(vim.api.nvim_del_user_command, n)
			end
			load()
			vim.cmd(string.format("%s%s %s", name, ev.bang and "!" or "", ev.args))
		end, {
			nargs = "*",
			bang = true,
			complete = function()
				return {}
			end,
		})
	end
end

--- Keymap that loads the plugin first. `rhs` is a function or an Ex command string.
---@param mode string|string[]
---@param lhs string
---@param rhs string|fun()
---@param load fun()
---@param opts? table
function M.key(mode, lhs, rhs, load, opts)
	vim.keymap.set(mode, lhs, function()
		load()
		if type(rhs) == "string" then
			vim.cmd(rhs)
		else
			rhs()
		end
	end, opts)
end

--- Load on the first matching autocmd event (then re-fire it for the plugin).
---@param event string|string[]
---@param load fun()
---@param pattern? string|string[]
function M.on(event, load, pattern)
	vim.api.nvim_create_autocmd(event, {
		pattern = pattern,
		once = true,
		callback = function(ev)
			load()
			if ev.event == "FileType" then
				vim.api.nvim_exec_autocmds(ev.event, { pattern = ev.match, modeline = false })
			else
				vim.api.nvim_exec_autocmds(ev.event, { buffer = ev.buf, modeline = false })
			end
		end,
	})
end

return M
