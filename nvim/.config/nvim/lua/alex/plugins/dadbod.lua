local defer = require("alex.defer")

local load = defer.loader({ "vim-dadbod", "vim-dadbod-ui", "vim-dadbod-completion" })

defer.cmd({ "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" }, load)
defer.key("n", "<leader>vdb", "DBUIToggle", load)
defer.on("FileType", load, { "sql", "mysql", "plsql" })
