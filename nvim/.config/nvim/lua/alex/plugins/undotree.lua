local defer = require("alex.defer")

local loader = defer.loader({ "nvim.undotree" })

defer.key("n", "<leader>u", function()
	require("undotree").open()
end, loader)
