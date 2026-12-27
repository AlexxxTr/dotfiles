local defer = require("alex.defer")

local orig_select = vim.ui.select
local load = defer.loader({ "fzf-lua" }, function()
	require("fzf-lua").setup({
		files = {
			previewer = "bat",
			cwd_prompt = false,
		},
		keymap = {
			fzf = {
				["ctrl-d"] = "preview-page-down",
				["ctrl-u"] = "preview-page-up",
				["ctrl-q"] = "select-all+accept",
			},
		},
		ui_select = function(fzf_opts, items)
			return vim.tbl_deep_extend("force", fzf_opts, {
				prompt = " ",
				winopts = {
					title = " " .. vim.trim((fzf_opts.prompt or "Select"):gsub("%s*:%s*$", "")) .. " ",
					title_pos = "center",
				},
			}, fzf_opts.kind == "codeaction" and {
				winopts = {
					layout = "vertical",
					-- height is number of items minus 15 lines for the preview, with a max of 80% screen height
					height = math.floor(math.min(vim.o.lines * 0.8 - 16, #items + 4) + 0.5) + 16,
					width = 0.5,
					preview = not vim.tbl_isempty(vim.lsp.get_clients({ bufnr = 0, name = "vtsls" })) and {
						layout = "vertical",
						vertical = "down:15,border-top",
						hidden = "hidden",
					} or {
						layout = "vertical",
						vertical = "down:15,border-top",
					},
				},
			} or {
				winopts = {
					width = 0.5,
					-- height is number of items, with a max of 80% screen height
					height = math.floor(math.min(vim.o.lines * 0.8, #items + 4) + 0.5),
				},
			})
		end,
	})
end)

-- route vim.ui.select (code actions etc.) through fzf-lua, loading it on first use
vim.ui.select = function(...)
	vim.ui.select = orig_select
	load()
	return vim.ui.select(...)
end

defer.cmd({ "FzfLua" }, load)

-- keep <c-j>/<c-k> inside the fzf terminal (they are mapped globally by harpoon)
vim.api.nvim_create_autocmd("FileType", {
	pattern = "fzf",
	callback = function(ev)
		vim.keymap.set("t", "<c-j>", "<c-j>", { buffer = ev.buf, nowait = true })
		vim.keymap.set("t", "<c-k>", "<c-k>", { buffer = ev.buf, nowait = true })
	end,
})

defer.key("n", "<leader>:", "FzfLua command_history", load, { desc = "Command History" })
defer.key("n", "<leader>ff", "FzfLua files", load, { desc = "Find Files" })
defer.key("n", "<leader>fb", "FzfLua buffers sort_mru=true sort_lastused=true", load, { desc = "Buffers" })
defer.key("n", "<leader>fg", "FzfLua git_files", load, { desc = "Find Files (git-files)" })
defer.key("n", "<leader>fr", "FzfLua oldfiles", load, { desc = "Recent" })
defer.key("n", "<leader>fs", "FzfLua lsp_document_symbols", load, { desc = "File symbols" })
defer.key("n", "<leader>gc", "FzfLua git_commits", load, { desc = "Git Commits" })
defer.key("n", "<leader>gcf", "FzfLua git_bcommits", load, { desc = "Git Commits" })
defer.key("n", '<leader>s"', "FzfLua registers", load, { desc = "Registers" })
defer.key("n", "<leader>sg", "FzfLua live_grep", load, { desc = "Live Grep" })
defer.key("n", "<leader>sa", "FzfLua autocmds", load, { desc = "Auto Commands" })
defer.key("n", "<leader>sb", "FzfLua grep_curbuf", load, { desc = "Buffer" })
defer.key("n", "<leader>sc", "FzfLua command_history", load, { desc = "Command History" })
defer.key("n", "<leader>sC", "FzfLua commands", load, { desc = "Commands" })
defer.key("n", "<leader>sd", "FzfLua diagnostics_document", load, { desc = "Document Diagnostics" })
defer.key("n", "<leader>sD", "FzfLua diagnostics_workspace", load, { desc = "Workspace Diagnostics" })
defer.key("n", "<leader>sh", "FzfLua help_tags", load, { desc = "Help Pages" })
defer.key("n", "<leader>sH", "FzfLua highlights", load, { desc = "Search Highlight Groups" })
defer.key("n", "<leader>sj", "FzfLua jumps", load, { desc = "Jumplist" })
defer.key("n", "<leader>sk", "FzfLua keymaps", load, { desc = "Key Maps" })
defer.key("n", "<leader>sl", "FzfLua loclist", load, { desc = "Location List" })
defer.key("n", "<leader>sM", "FzfLua man_pages", load, { desc = "Man Pages" })
defer.key("n", "<leader>sm", "FzfLua marks", load, { desc = "Jump to Mark" })
defer.key("n", "<leader>sR", "FzfLua resume", load, { desc = "Resume" })
defer.key("n", "<leader>sq", "FzfLua quickfix", load, { desc = "Quickfix List" })

return load
