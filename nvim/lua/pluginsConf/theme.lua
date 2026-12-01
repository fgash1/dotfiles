require("tokyonight").setup({
	style = "night",
	light_style = "day",
	transparent = not vim.g.neovide,
	styles = {
		comments = { italic = false },
		keywords = { italic = false },
		sidebars = "transparent",
		floats = "transparent",
	},
	sidebars = { "qf", "help" },
	day_brightness = 0.3,
})

local theme1 = "tokyonight"
local theme2 = "kanagawa"
local theme3 = "minimal"

local currentTheme = theme1
vim.cmd.colorscheme(currentTheme)

local function chTheme()
	if currentTheme == theme1 then
		currentTheme = theme2
	elseif currentTheme == theme2 then
		currentTheme = theme3
	else
		currentTheme = theme1
	end
	vim.cmd.colorscheme(currentTheme)
end

_G.chTheme = chTheme
