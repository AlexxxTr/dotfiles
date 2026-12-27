local defer = require("alex.defer")
local load_fzf = require("alex.plugins.fzf")

local load = defer.loader({ "octo.nvim" }, function()
	load_fzf() -- octo uses the fzf-lua picker
	require("octo").setup({
		enable_builtin = true,
		default_to_projects_v2 = false,
		default_merge_method = "rebase",
		picker = "fzf-lua",
		picker_config = {
			use_emojis = true,
		},
	})
end)

defer.cmd({ "Octo" }, load)
defer.on("BufReadCmd", load, "octo://*")

defer.key("n", "<leader>o", "Octo actions", load)
defer.key("n", "<leader>gi", "Octo issue list", load, { desc = "List Issues (Octo)" })
defer.key("n", "<leader>gI", "Octo issue search", load, { desc = "Search Issues (Octo)" })
defer.key("n", "<leader>gp", "Octo pr list", load, { desc = "List PRs (Octo)" })
defer.key("n", "<leader>gP", "Octo pr search", load, { desc = "Search PRs (Octo)" })
defer.key("n", "<leader>gr", "Octo repo list", load, { desc = "List Repos (Octo)" })
defer.key("n", "<leader>gS", "Octo search", load, { desc = "Search (Octo)" })

vim.api.nvim_create_autocmd("FileType", {
	pattern = "octo",
	callback = function(ev)
		vim.keymap.set("i", "@", "@<C-x><C-o>", { buffer = ev.buf, silent = true })
		vim.keymap.set("i", "#", "#<C-x><C-o>", { buffer = ev.buf, silent = true })
	end,
})
