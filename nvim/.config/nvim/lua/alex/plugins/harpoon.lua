local defer = require("alex.defer")

local load = defer.loader({ "harpoon" }, function()
	require("harpoon"):setup({})
end)

local function key(lhs, fn, opts)
	defer.key("n", lhs, function()
		fn(require("harpoon"))
	end, load, opts)
end

key("<C-e>", function(h)
	h.ui:toggle_quick_menu(h:list())
end, { desc = "Open harpoon window" })
key("<leader>a", function(h)
	h:list():add()
end)
for i, lhs in ipairs({ "<C-h>", "<C-j>", "<C-k>", "<C-l>" }) do
	key(lhs, function(h)
		h:list():select(i)
	end)
end
