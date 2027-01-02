local defer = require("alex.defer")
local load_fzf = require("alex.plugins.fzf")
local load_diffbandit = require("alex.plugins.diffbandit")

local load = defer.loader({ "neogit" }, function()
	load_fzf() -- optional integrations, must be on rtp first
	load_diffbandit()
	require("neogit").setup({
		kind = "split_above_all",
		diff_viewer = "diffbandit", -- not auto-detected, only diffview/codediff are
		mappings = {
			status = {
				-- Neogit doesn't hand conflicts to diffbandit, so resolve them there ourselves:
				-- conflicted file under the cursor -> 3-way merge, anywhere else -> commit panel
				-- (lists every conflict). :w in the result pane resolves and stages the file.
				["gm"] = function()
					local status = require("neogit.buffers.status").instance()
					local item = status and status.buffer.ui:get_selection().item
					if item and require("neogit.lib.git").status.is_unmerged(item.mode) then
						require("diffbandit").merge(item.absolute_path)
					else
						vim.cmd("DiffBandit commit")
					end
				end,
			},
		},
	})
end)

defer.cmd({ "Neogit" }, load)
defer.key("n", "<leader>gs", "Neogit", load, { desc = "Show Neogit UI" })
