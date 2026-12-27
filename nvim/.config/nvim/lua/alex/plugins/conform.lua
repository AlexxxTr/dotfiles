local defer = require("alex.defer")

local prettier = { "prettierd", "prettier", stop_after_first = true }

local load = defer.loader({ "conform.nvim" }, function()
	require("conform").setup({
		formatters_by_ft = {
			lua = { "stylua" },
			javascript = prettier,
			typescript = prettier,
			javascriptreact = prettier,
			typescriptreact = prettier,
			css = prettier,
			html = prettier,
			json = prettier,
			bash = { "shfmt" },
			markdown = { "markdownlint-cli2" },
			typst = { "typstyle" },
			python = { "ruff", "black", stop_after_first = true },
		},
	})
end)

defer.cmd({ "ConformInfo" }, load)
defer.key("n", "<leader>fn", function()
	require("conform").format({ async = true })
end, load)
