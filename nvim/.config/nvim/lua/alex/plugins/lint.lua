local lint = require("lint")

lint.linters_by_ft = {
	javascript = { "eslint_d" },
	typescript = { "eslint_d", "cspell" },
	markdown = { "markdownlint-cli2" },
	sh = { "shellcheck" },
	["*"] = { "cspell" },
}

-- Same behaviour as the lazy.nvim setup: automatic linting only starts
-- after the first manual <leader>l in the session.
local auto_lint = false

vim.keymap.set("n", "<leader>l", function()
	lint.try_lint()
	if auto_lint then
		return
	end
	auto_lint = true
	vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
		callback = function()
			lint.try_lint()
		end,
	})
end, { desc = "Lint the file (with spellcheck)" })
