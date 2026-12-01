vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.termguicolors = true

require("nvim-tree").setup({
	sort = {
		sorter = "case_sensitive",
	},
	view = {
        adaptive_size = true
	},
	renderer = {
		group_empty = true,
		icons = {
			glyphs = {
				git = {
					untracked = "?",
				},
			},
		},
	},
	filters = {
		dotfiles = true,
	},
})
