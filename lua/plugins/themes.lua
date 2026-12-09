-- ============================================================
-- THEME COLLECTION
-- ============================================================

vim.pack.add({
	-- Existing
	{ src = "https://github.com/folke/tokyonight.nvim" },
	{ src = "https://github.com/rebelot/kanagawa.nvim" },
	{ src = "https://github.com/EdenEast/nightfox.nvim" },
	{ src = "https://github.com/scottmckendry/cyberdream.nvim" },
	{ src = "https://github.com/rose-pine/neovim" },

	-- New
	{ src = "https://github.com/sainnhe/gruvbox-material" },
	{ src = "https://github.com/sainnhe/everforest" },
	{ src = "https://github.com/navarasu/onedark.nvim" },
	{ src = "https://github.com/olimorris/onedarkpro.nvim" },
	{ src = "https://github.com/Mofiqul/dracula.nvim" },
	{ src = "https://github.com/projekt0n/github-nvim-theme" },
	{ src = "https://github.com/sainnhe/sonokai" },
	{ src = "https://github.com/craftzdog/solarized-osaka.nvim" },
	{ src = "https://github.com/marko-cerovac/material.nvim" },
	{ src = "https://github.com/nyoom-engineering/oxocarbon.nvim" },
	{ src = "https://github.com/ribru17/bamboo.nvim" },
	{ src = "https://github.com/Mofiqul/vscode.nvim" },
	{ src = "https://github.com/AlexvZyl/nordic.nvim" },
	{ src = "https://github.com/maxmx03/fluoromachine.nvim" },
	{ src = "https://github.com/RedsXDD/neopywal.nvim" },
	-- Modern VS Code-like theme
	{
		src = "https://github.com/code-2026-theme/nvim",
		name = "code-2026",
	},
})

-- ============================================================
-- TOKYO NIGHT
-- ============================================================

require("tokyonight").setup({
	style = "moon",

	transparent = true,

	styles = {
		comments = { italic = true },
		keywords = { italic = true },
		functions = { bold = true },
		variables = {},
		sidebars = "transparent",
		floats = "transparent",
	},

	sidebars = {
		"qf",
		"help",
		"terminal",
		"packer",
	},

	dim_inactive = false,

	lualine_bold = true,

	on_highlights = function(hl, colors)
		hl.CursorLine = { bg = colors.bg_highlight }
		hl.Visual = { bg = colors.bg_visual }
		hl.WinSeparator = { fg = colors.blue }
		hl.FloatBorder = { fg = colors.blue }
	end,
})

-- ============================================================
-- KANAGAWA
-- ============================================================

require("kanagawa").setup({
	transparent = true,

	dimInactive = false,

	terminalColors = true,

	theme = "dragon",

	colors = {
		theme = {
			all = {
				ui = {
					bg_gutter = "none",
				},
			},
		},
	},

	overrides = function(colors)
		return {
			CursorLine = { bg = colors.theme.ui.bg_p1 },
			Visual = { bg = colors.theme.ui.bg_p2 },

			WinSeparator = {
				fg = colors.theme.ui.special,
			},

			FloatBorder = {
				fg = colors.theme.ui.special,
			},
		}
	end,
})

-- ============================================================
-- NIGHTFOX
-- ============================================================

require("nightfox").setup({
	options = {
		transparent = true,
		terminal_colors = true,
		dim_inactive = false,
		styles = {
			comments = "italic",
			keywords = "bold",
			functions = "bold",
			variables = "NONE",
		},
	},

	groups = {
		all = {
			NormalFloat = {
				bg = "NONE",
			},

			FloatBorder = {
				fg = "blue",
				bg = "NONE",
			},

			CursorLine = {
				bg = "bg1",
			},

			Visual = {
				bg = "bg3",
			},
		},
	},
})

-- ============================================================
-- CYBERDREAM
-- ============================================================

require("cyberdream").setup({
	variant = "default",

	transparent = true,

	italic_comments = true,

	terminal_colors = true,

	saturation = 1,

	borderless_pickers = true,

	cache = true,

	highlights = {
		CursorLine = {
			bg = "#111318",
		},

		Visual = {
			bg = "#263247",
		},

		WinSeparator = {
			fg = "#5ea1ff",
		},

		FloatBorder = {
			fg = "#5ea1ff",
		},
	},
})

-- ============================================================
-- ROSE PINE
-- ============================================================

require("rose-pine").setup({
	variant = "main",

	dark_variant = "main",

	disable_background = true,

	disable_float_background = true,

	styles = {
		bold = true,
		italic = true,
		transparency = true,
	},

	highlight_groups = {
		CursorLine = {
			bg = "overlay",
		},

		Visual = {
			bg = "highlight_med",
		},

		WinSeparator = {
			fg = "pine",
		},

		FloatBorder = {
			fg = "pine",
		},
	},
})

-- ============================================================
-- GRUVBOX MATERIAL
-- ============================================================

vim.g.gruvbox_material_background = "hard"
vim.g.gruvbox_material_transparent_background = 0
vim.g.gruvbox_material_enable_italic = 1
vim.g.gruvbox_material_better_performance = 0

-- ============================================================
-- EVERFOREST
-- ============================================================

vim.g.gruvbox_material_background = "hard"
vim.g.gruvbox_material_foreground = "material"
vim.g.gruvbox_material_transparent_background = 0
vim.g.gruvbox_material_enable_italic = 0
vim.g.gruvbox_material_enable_bold = 0
vim.g.gruvbox_material_float_style = "blend"
vim.g.gruvbox_material_better_performance = 1

-- ============================================================
-- ONEDARK
-- ============================================================

require("onedark").setup({
	style = "cool",

	transparent = true,

	term_colors = true,

	ending_tildes = false,

	cmp_itemkind_reverse = false,

	code_style = {
		comments = "italic",
		keywords = "bold",
		functions = "bold",
		strings = "NONE",
		variables = "NONE",
	},
})

-- ============================================================
-- ONEDARK PRO
-- ============================================================

require("onedarkpro").setup({
	options = {
		transparency = true,
		cursorline = true,
		terminal_colors = true,
		highlight_inactive_windows = false,
		highlight_inactive_statusline = false,
	},

	styles = {
		comments = "italic",
		keywords = "bold",
		functions = "bold",
	},
})

-- ============================================================
-- DRACULA
-- ============================================================

require("dracula").setup({
	transparent_bg = true,

	italic_comment = true,

	show_end_of_buffer = true,

	lualine_bg_color = "None",

	overrides = {
		CursorLine = {
			bg = "#20222b",
		},

		Visual = {
			bg = "#44475a",
		},

		FloatBorder = {
			fg = "#bd93f9",
			bg = "NONE",
		},

		WinSeparator = {
			fg = "#6272a4",
		},
	},
})

-- ============================================================
-- GITHUB
-- ============================================================

require("github-theme").setup({
	options = {
		transparent = true,
		terminal_colors = true,
		hide_end_of_buffer = true,
		dim_inactive = false,
	},

	specs = {
		all = {
			syntax = {
				func = "green",
				keyword = "purple",
				string = "blue",
				type = "cyan",
			},
		},
	},
})

-- ============================================================
-- SONOKAI
-- ============================================================

vim.g.sonokai_style = "andromeda"
vim.g.sonokai_transparent_background = 1
vim.g.sonokai_enable_italic = 1
vim.g.sonokai_better_performance = 1

-- ============================================================
-- SOLARIZED OSAKA
-- ============================================================

require("solarized-osaka").setup({
	transparent = true,

	terminal_colors = true,

	styles = {
		comments = { italic = true },
		keywords = { bold = true },
		functions = { bold = true },
	},

	sidebars = {
		"qf",
		"help",
		"terminal",
		"packer",
	},
})

-- ============================================================
-- MATERIAL
-- ============================================================

require("material").setup({
	contrast = {
		terminal = false,
		sidebars = false,
		floating_windows = false,
		cursor_line = true,
		non_current_windows = false,
	},

	styles = {
		comments = {
			italic = true,
		},

		functions = {
			bold = true,
		},

		keywords = {
			bold = true,
		},
	},

	plugins = {
		"gitsigns",
		"nvim-cmp",
		"nvim-tree",
		"telescope",
		"which-key",
	},

	disable = {
		colored_cursor = false,
		borders = false,
		background = true,
		term_colors = false,
		eob_lines = true,
	},
})

-- ============================================================
-- OXOCARBON
-- ============================================================

vim.g.oxocarbon_lua_transparent = true

-- ============================================================
-- BAMBOO
-- ============================================================

require("bamboo").setup({
	style = "multiplex",

	transparent = true,

	dim_inactive = false,

	lualine = {
		transparent = true,
	},

	code_style = {
		comments = {
			italic = true,
		},

		keywords = {
			bold = true,
		},

		functions = {
			bold = true,
		},
	},
})

-- ============================================================
-- VSCODE
-- ============================================================

require("vscode").setup({
	transparent = true,

	italic_comments = true,

	underline_links = true,

	disable_nvimtree_bg = true,

	group_overrides = {
		CursorLine = {
			bg = "#17191d",
		},

		Visual = {
			bg = "#263b50",
		},

		FloatBorder = {
			fg = "#569cd6",
			bg = "NONE",
		},

		WinSeparator = {
			fg = "#30343b",
		},
	},
})

-- ============================================================
-- NORDIC
-- ============================================================

require("nordic").setup({
	transparent = {
		bg = true,
		float = true,
	},

	bright_border = true,

	reduced_blue = true,

	cursorline = {
		bold = true,
		theme = "dark",
	},

	on_highlight = function(hl, palette)
		hl.CursorLine = {
			bg = palette.gray0,
		}

		hl.Visual = {
			bg = palette.gray2,
		}

		hl.FloatBorder = {
			fg = palette.blue1,
			bg = "NONE",
		}
	end,
})

-- ============================================================
-- FLUOROMACHINE
-- ============================================================

require("fluoromachine").setup({
	glow = true,

	theme = "fluoromachine",

	transparent = true,

	brightness = 0.5,

	overrides = {
		CursorLine = {
			bg = "#15151f",
		},

		Visual = {
			bg = "#29294a",
		},

		WinSeparator = {
			fg = "#8be9fd",
		},
	},
})

-- ============================================================
-- CODE 2026
-- ============================================================

require("code-2026").setup({
	background = "dark",

	transparent = true,

	terminal_colors = true,

	dim_inactive = false,

	styles = {
		floats = "solid",

		comments = {
			italic = true,
		},

		keywords = {
			bold = true,
		},

		functions = {
			bold = true,
		},

		types = {
			bold = true,
		},
	},

	palette = {
		bg = "#0d0e0f",
		bg_alt = "#111315",

		accent = "#5ea1ff",
		accent_alt = "#79c0ff",
	},

	on_highlights = function(hl, colors)
		hl.CursorLine = {
			bg = "#11151b",
		}

		hl.Visual = {
			bg = "#203047",
		}

		hl.WinSeparator = {
			fg = colors.accent,
		}

		hl.FloatBorder = {
			fg = colors.accent,
		}
	end,
})

require("neopywal").setup({
	transparent_background = true,
})
