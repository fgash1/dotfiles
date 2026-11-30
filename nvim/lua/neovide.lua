if not vim.g.neovide then
	return
end

vim.o.guifont = "JetBrainsMono Nerd Font:h11"

vim.g.neovide_refresh_rate = 320
vim.g.neovide_refresh_rate_idle = 5
vim.g.neovide_no_idle = false

vim.g.neovide_scroll_animation_length = 0.25
vim.g.neovide_scroll_animation_far_lines = 1
vim.g.neovide_position_animation_length = 0.15

vim.g.neovide_cursor_animation_length = 0.08
vim.g.neovide_cursor_trail_size = 0.6
vim.g.neovide_cursor_smooth_blink = true
vim.g.neovide_cursor_vfx_mode = ""

vim.g.neovide_opacity = 0.85
vim.g.neovide_normal_opacity = 0.85
vim.g.neovide_padding_top = 8
vim.g.neovide_padding_left = 8
vim.g.neovide_padding_right = 8

vim.keymap.set({ "n", "v", "s", "x", "o", "i", "l", "c", "t" }, "<C-S-v>", function()
	vim.api.nvim_paste(vim.fn.getreg("+"), true, -1)
end)

vim.g.neovide_scale_factor = 1.0
local function zoom(factor)
	vim.g.neovide_scale_factor = factor and vim.g.neovide_scale_factor * factor or 1.0
end
vim.keymap.set({ "n", "v" }, "<C-=>", function() zoom(1.1) end)
vim.keymap.set({ "n", "v" }, "<C-->", function() zoom(1 / 1.1) end)
vim.keymap.set({ "n", "v" }, "<C-0>", function() zoom() end)
