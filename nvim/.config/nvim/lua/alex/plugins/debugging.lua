local defer = require("alex.defer")

local function get_args(config)
	local args = type(config.args) == "function" and (config.args() or {}) or config.args or {} --[[@as string[] | string ]]
	local args_str = type(args) == "table" and table.concat(args, " ") or args --[[@as string]]

	config = vim.deepcopy(config)
	---@cast args string[]
	config.args = function()
		local new_args = vim.fn.expand(vim.fn.input("Run with args: ", args_str)) --[[@as string]]
		if config.type and config.type == "java" then
			---@diagnostic disable-next-line: return-type-mismatch
			return new_args
		end
		return require("dap.utils").splitstr(new_args)
	end
	return config
end

local load = defer.loader({ "nvim-dap", "nvim-dap-ui" }, function()
	local dap = require("dap")
	local dapui = require("dapui")

	dapui.setup({})
	dap.listeners.after.event_initialized["dapui_config"] = function()
		dapui.open({})
	end
	dap.listeners.before.event_terminated["dapui_config"] = function()
		dapui.close({})
	end
	dap.listeners.before.event_exited["dapui_config"] = function()
		dapui.close({})
	end
end)

-- mason-nvim-dap: only made available (never set up), as before
defer.cmd(
	{ "DapInstall", "DapUninstall" },
	defer.loader({ "mason-nvim-dap.nvim" }, function()
		require("alex.plugins.lsp")() -- mason
	end)
)

defer.key("n", "<leader>dB", function()
	require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, load, { desc = "Breakpoint Condition" })
defer.key("n", "<leader>db", function()
	require("dap").toggle_breakpoint()
end, load, { desc = "Toggle Breakpoint" })
defer.key("n", "<leader>dc", function()
	require("dap").continue()
end, load, { desc = "Run/Continue" })
defer.key("n", "<leader>da", function()
	require("dap").continue({ before = get_args })
end, load, { desc = "Run with Args" })
defer.key("n", "<leader>dC", function()
	require("dap").run_to_cursor()
end, load, { desc = "Run to Cursor" })
defer.key("n", "<leader>dg", function()
	require("dap").goto_()
end, load, { desc = "Go to Line (No Execute)" })
defer.key("n", "<leader>di", function()
	require("dap").step_into()
end, load, { desc = "Step Into" })
defer.key("n", "<leader>dj", function()
	require("dap").down()
end, load, { desc = "Down" })
defer.key("n", "<leader>dk", function()
	require("dap").up()
end, load, { desc = "Up" })
defer.key("n", "<leader>dl", function()
	require("dap").run_last()
end, load, { desc = "Run Last" })
defer.key("n", "<leader>do", function()
	require("dap").step_out()
end, load, { desc = "Step Out" })
defer.key("n", "<leader>dO", function()
	require("dap").step_over()
end, load, { desc = "Step Over" })
defer.key("n", "<leader>dP", function()
	require("dap").pause()
end, load, { desc = "Pause" })
defer.key("n", "<leader>dr", function()
	require("dap").repl.toggle()
end, load, { desc = "Toggle REPL" })
defer.key("n", "<leader>ds", function()
	require("dap").session()
end, load, { desc = "Session" })
defer.key("n", "<leader>dt", function()
	require("dap").terminate()
end, load, { desc = "Terminate" })
defer.key("n", "<leader>dw", function()
	require("dap.ui.widgets").hover()
end, load, { desc = "Widgets" })
defer.key("n", "<leader>du", function()
	require("dapui").toggle({})
end, load, { desc = "Dap UI" })
defer.key({ "n", "v" }, "<leader>de", function()
	require("dapui").eval()
end, load, { desc = "Eval" })
