local defer = require("alex.defer")

local load = defer.loader({ "undotree" })

defer.cmd({ "UndotreeToggle", "UndotreeShow", "UndotreeHide", "UndotreeFocus" }, load)
defer.key("n", "<leader>u", "UndotreeToggle", load)
