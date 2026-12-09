vim.pack.add({
	{ src = "https://github.com/saghen/blink.cmp", version = "v1.10.1" },
	{ src = "https://github.com/rafamadriz/friendly-snippets" },
	{ src = "https://github.com/windwp/nvim-ts-autotag" },
})

local ok, blink = pcall(require, "blink.cmp")
if not ok then
	return
end

require("nvim-ts-autotag").setup()

blink.setup({
	keymap = {
		preset = "enter",
		["<C-j>"] = { "show", "show_documentation", "hide_documentation" },
	},

	sources = {
		default = {
			"lsp",
			"lazydev",
			"path",
			"snippets",
			"buffer",
			"laravel",
		},

		providers = {
			lsp = {
				name = "LSP",
				module = "blink.cmp.sources.lsp",
			},

			lazydev = {
				name = "LazyDev",
				module = "lazydev.integrations.blink",
				score_offset = 100,
			},

			path = {
				name = "Path",
				module = "blink.cmp.sources.path",
			},

			snippets = {
				name = "Snippets",
				module = "blink.cmp.sources.snippets",
				score_offset = -3,
			},

			buffer = {
				name = "Buffer",
				module = "blink.cmp.sources.buffer",
			},
			laravel = {
				name = "Laravel",
				module = "laravel.extensions.completion.blink",
				score_offset = 95,
			},
		},
	},

	completion = {
		menu = {
			border = vim.g.border_style,
			scrolloff = 1,
			scrollbar = false,
		},

		documentation = {
			auto_show_delay_ms = 0,
			auto_show = true,

			window = {
				border = vim.g.border_style,
			},
		},
	},
})
