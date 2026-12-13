local languages = {
	"c",
	"cpp",
	"lua",
	"vim",
	"vimdoc",
	"query",
	"javascript",
	"typescript",
	"php",
	"java",
	"python",
	"html",
	"css",
	"scss",
	"twig",
	"markdown",
	"markdown_inline",
    "nix",
}

require("nvim-treesitter").install(languages)

vim.api.nvim_create_autocmd("FileType", {
	pattern = languages,
	callback = function()
		vim.treesitter.start()
		vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})
