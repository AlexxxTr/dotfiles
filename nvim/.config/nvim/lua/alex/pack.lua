-- Plugin management with the native vim.pack (Neovim 0.12+).
-- Update: :packupdate   Remove: :packdel <name>   Lockfile: nvim-pack-lock.json

-- Build hooks (must be registered before vim.pack.add to run on install)
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if kind ~= "install" and kind ~= "update" then
			return
		end
		if name == "nvim-treesitter" then
			if not ev.data.active then
				vim.cmd.packadd(name)
			end
			vim.cmd("TSUpdate")
		end
	end,
})

local function gh(repo)
	return "https://github.com/" .. repo
end

-- Loaded at startup
vim.pack.add({
	-- libraries
	gh("nvim-lua/plenary.nvim"),
	gh("nvim-tree/nvim-web-devicons"),
	gh("nvim-neotest/nvim-nio"),

	gh("folke/tokyonight.nvim"),
	gh("tpope/vim-abolish"),
	gh("mfussenegger/nvim-lint"),
	gh("chentoast/marks.nvim"),
	gh("stevearc/oil.nvim"),
	{ src = gh("kylechui/nvim-surround"), version = vim.version.range("*") },
	{ src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
}, { confirm = false })

-- Installed, but only loaded on demand (see alex/defer.lua and the plugin files)
vim.pack.add({
	gh("stevearc/conform.nvim"),
	gh("zbirenbaum/copilot.lua"),
	gh("tpope/vim-dadbod"),
	gh("kristijanhusak/vim-dadbod-ui"),
	gh("kristijanhusak/vim-dadbod-completion"),
	gh("mfussenegger/nvim-dap"),
	gh("rcarriga/nvim-dap-ui"),
	gh("ibhagwan/fzf-lua"),
	gh("NeogitOrg/neogit"),
	gh("lewis6991/gitsigns.nvim"),
	{ src = gh("theprimeagen/harpoon"), version = "harpoon2" },
	gh("pwntester/octo.nvim"),
	gh("mbbill/undotree"),
	gh("folke/zen-mode.nvim"),

	-- lsp / completion
	gh("neovim/nvim-lspconfig"),
	gh("mason-org/mason.nvim"),
	gh("mason-org/mason-lspconfig.nvim"),
	gh("jay-babu/mason-nvim-dap.nvim"),
	gh("rafamadriz/friendly-snippets"),
	gh("giuxtaposition/blink-cmp-copilot"),
	{ src = gh("saghen/blink.cmp"), version = vim.version.range("1") },
}, { confirm = false, load = function() end })

for _, name in ipairs({
	"colors",
	"conform",
	"copilot",
	"dadbod",
	"debugging",
	"fzf",
	"git",
	"gitsigns",
	"harpoon",
	"lint",
	"lsp",
	"marks",
	"octo",
	"oil",
	"surround",
	"treesitter",
	"undotree",
	"zenmode",
}) do
	require("alex.plugins." .. name)
end
