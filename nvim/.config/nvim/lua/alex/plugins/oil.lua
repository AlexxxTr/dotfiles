local defer = require("alex.defer")

-- oil replaces netrw; disable it up front so it can't grab directories before oil loads
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local loader = defer.loader({ "oil.nvim" }, function()
	require("oil").setup({
		skip_confirm_for_simple_edits = true,
	})
end)

defer.cmd({ "Oil" }, loader)
defer.key("n", "<leader>pv", "Oil", loader, { desc = "Open file explorer" })

-- `nvim .`, `:e dir/`: load oil on the first directory buffer (setup hijacks the current buffer)
vim.api.nvim_create_autocmd("BufEnter", {
	group = vim.api.nvim_create_augroup("alex_oil_defer", {}),
	callback = function(ev)
		if vim.fn.isdirectory(vim.api.nvim_buf_get_name(ev.buf)) == 1 then
			loader()
			-- after VimEnter setup() renders the buffer itself; during startup the read already happened
			if vim.v.vim_did_enter == 0 and vim.bo[ev.buf].filetype ~= "oil" then
				require("oil").load_oil_buffer(ev.buf)
			end
			return true -- remove this autocmd
		end
	end,
})
