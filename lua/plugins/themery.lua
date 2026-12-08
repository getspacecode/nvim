vim.pack.add({
	{ src = "https://github.com/zaldih/themery.nvim" },
})

require("themery").setup({
	themes = {
		-- TokyoNight
		"tokyonight-moon",
		"tokyonight-storm",
		"tokyonight-night",
		"tokyonight-day",
		"neopywal-dark",
		-- Catppuccin
		"catppuccin-mocha",
		"catppuccin-macchiato",
		"catppuccin-frappe",
		"catppuccin-latte",

		-- Kanagawa
		"kanagawa-dragon",
		"kanagawa-wave",
		"kanagawa-lotus",

		-- Nightfox
		"nightfox",
		"carbonfox",
		"dawnfox",
		"duskfox",
		"dayfox",
		"terafox",
		"nordfox",

		-- Cyberdream
		"cyberdream",

		-- Rose Pine
		"rose-pine",
		"rose-pine-moon",
		"rose-pine-dawn",

		-- Gruvbox Material
		"gruvbox-material",

		-- Everforest
		"everforest",

		-- OneDark
		"onedark",

		-- OneDark Pro
		"onedark",
		"onelight",
		"onedark_vivid",
		"onedark_dark",

		-- Dracula
		"dracula",

		-- GitHub
		"github_dark",
		"github_dark_default",
		"github_dark_colorblind",
		"github_dark_high_contrast",

		-- Sonokai
		"sonokai",

		-- Solarized Osaka
		"solarized-osaka",

		-- Material
		"material",

		-- Oxocarbon
		"oxocarbon",

		-- Bamboo
		"bamboo",

		-- VSCode
		"vscode",

		-- Nordic
		"nordic",

		-- Fluoromachine
		"fluoromachine",

		-- Code 2026
		"code-2026",
	},

	livePreview = true,
})
