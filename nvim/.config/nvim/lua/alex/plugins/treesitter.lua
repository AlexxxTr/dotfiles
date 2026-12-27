local parsers = { "vimdoc", "javascript", "typescript", "c", "lua", "rust" }

-- Compiling parsers needs the tree-sitter CLI (pacman -S tree-sitter-cli)
if vim.fn.executable("tree-sitter") == 1 then
	require("nvim-treesitter").install(parsers)
end

vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		pcall(vim.treesitter.start, ev.buf)
	end,
})
