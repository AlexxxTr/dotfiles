local defer = require("alex.defer")

local load = defer.loader({ "zen-mode.nvim" }, function()
	require("zen-mode").setup({})
end)

defer.cmd({ "ZenMode" }, load)
defer.key("n", "<leader>zz", "ZenMode", load, { desc = "Toggle Zen Mode" })
