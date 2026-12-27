local defer = require("alex.defer")
local load_fzf = require("alex.plugins.fzf")

local load = defer.loader({ "neogit" }, function()
	load_fzf() -- optional integration, must be on rtp first
	require("neogit").setup({
		kind = "split_above_all",
	})
end)

defer.cmd({ "Neogit" }, load)
defer.key("n", "<leader>gs", "Neogit", load, { desc = "Show Neogit UI" })
