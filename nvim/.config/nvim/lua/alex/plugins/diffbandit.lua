local defer = require("alex.defer")

local load = defer.loader({ "diffbandit.nvim" }, function()
	require("diffbandit").setup()
end)

-- DiffBanditLaunch: used by the standalone `diffbandit` launcher script
defer.cmd({ "DiffBandit", "DiffBanditLaunch" }, load)

defer.key("n", "<leader>o", "DiffBandit menu", load, { desc = "Git menu (DiffBandit)" })
defer.key("n", "<leader>gd", "DiffBandit git", load, { desc = "Review changes (DiffBandit)" })
defer.key("n", "<leader>gl", "DiffBandit log", load, { desc = "Git log (DiffBandit)" })
defer.key("n", "<leader>gb", "DiffBandit branches", load, { desc = "Branches (DiffBandit)" })
defer.key("n", "<leader>gp", "DiffBandit pr --review-requested", load, { desc = "PRs awaiting my review (DiffBandit)" })
defer.key("n", "<leader>gP", "DiffBandit pr", load, { desc = "All PRs (DiffBandit)" })

return load
