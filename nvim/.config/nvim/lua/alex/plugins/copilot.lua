local defer = require("alex.defer")

-- First time: run :Copilot auth
local load = defer.loader({ "copilot.lua" }, function()
	require("copilot").setup({
		suggestion = {
			enabled = false,
			auto_trigger = true,
			hide_during_completion = vim.g.ai_cmp,
			keymap = {
				accept = false, -- handled by blink.cmp
				next = "<M-]>",
				prev = "<M-[>",
			},
		},
		panel = { enabled = false },
		filetypes = {
			markdown = true,
			help = true,
		},
	})
end)

defer.on("InsertEnter", load)
defer.cmd({ "Copilot" }, load)

return load
