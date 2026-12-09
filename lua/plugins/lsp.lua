vim.pack.add({
	{
		src = "https://github.com/neovim/nvim-lspconfig",
	},
})
vim.lsp.config("tailwindcss", {
	cmd = { "tailwindcss-language-server", "--stdio" },
	filetypes = {
		"html",
		"css",
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
	},
	root_markers = {
		"tailwind.config.js",
		"tailwind.config.ts",
		"postcss.config.js",
		"package.json",
	},
})
vim.lsp.enable("tailwindcss")
vim.lsp.config("ts_ls", {
	filetypes = {
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
	},

	root_markers = {
		"tsconfig.json",
		"jsconfig.json",
		"package.json",
		".git",
	},
})

vim.lsp.config("emmet_language_server", {
	filetypes = {
		"html",
		"css",
		"scss",
		"javascriptreact",
		"typescriptreact",
	},
})

vim.lsp.config("graphql", {
	cmd = { "graphql-lsp", "server", "-m", "stream" },

	filetypes = {
		"graphql",
	},

	root_markers = {
		"graphql.config.json",
		"graphql.config.js",
		".graphqlrc",
		".graphqlrc.json",
		"package.json",
		".git",
	},

	flags = {
		debounce_text_changes = 150,
	},
})

vim.lsp.enable({
	"ts_ls",
	"emmet_language_server",
	"graphql",
})

vim.lsp.config("intelephense", {
	cmd = { "intelephense", "--stdio" },
	filetypes = { "php" },
	root_markers = { "composer.json", "artisan", ".git" },
	settings = {
		intelephense = { files = { maxSize = 2000000 } },
	},
})
vim.lsp.enable("laravel_lsp")
vim.lsp.config("laravel_lsp", {
	cmd = { "laravel-lsp" },
	filetypes = { "php", "blade" },
	root_markers = { "artisan" },
})
vim.lsp.enable("intelephense")
