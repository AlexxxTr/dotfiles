local parsers = { "vimdoc", "javascript", "typescript", "c", "lua", "rust", "blood" }

-- Blood (~/.blood): official grammar + highlight queries, not in nvim-treesitter's registry
vim.api.nvim_create_autocmd("User", {
	pattern = "TSUpdate",
	callback = function()
		require("nvim-treesitter.parsers").blood = {
			install_info = { url = "https://github.com/anomalyco/tree-sitter-blood", queries = "queries" },
		}
	end,
})

-- Compiling parsers needs the tree-sitter CLI (pacman -S tree-sitter-cli)
if vim.fn.executable("tree-sitter") == 1 then
	require("nvim-treesitter").install(parsers)
end

vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		pcall(vim.treesitter.start, ev.buf)
	end,
})
