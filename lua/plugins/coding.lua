vim.pack.add({
	{ src = "https://github.com/stevearc/conform.nvim" },
	{ src = "https://github.com/mfussenegger/nvim-lint" },
	{ src = "https://github.com/folke/flash.nvim" },
	{ src = "https://github.com/folke/todo-comments.nvim" },
	{ src = "https://github.com/folke/trouble.nvim" },
})
local conform = require("conform")
local lint = require("lint")

conform.setup({
	formatters_by_ft = {
		lua = { "stylua" },

		javascript = { "prettier" },
		javascriptreact = { "prettier" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },

		json = { "prettier" },
		jsonc = { "prettier" },
		css = { "prettier" },
		scss = { "prettier" },
		html = { "prettier" },
		markdown = { "prettier" },
		yaml = { "prettier" },

		java = { "google-java-format" },
		go = { "gofmt" },
		rust = { "rustfmt" },
		sh = { "shfmt" },
	},

	format_on_save = function(bufnr)
		if vim.bo[bufnr].buftype ~= "" then
			return
		end

		if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
			return
		end

		return {
			timeout_ms = 1000,
			lsp_format = "fallback",
		}
	end,

	default_format_opts = {
		lsp_format = "fallback",
	},

	notify_on_error = true,
	notify_no_formatters = false,
})

vim.keymap.set({ "n", "v" }, "<C-f>", function()
	conform.format({
		async = false,
		lsp_format = "fallback",
		timeout_ms = 1000,
	})
end, {
	desc = "Format",
})

vim.api.nvim_create_user_command("FormatInfo", function()
	vim.cmd("ConformInfo")
end, {
	desc = "Show formatter information",
})

vim.api.nvim_create_user_command("FormatDisable", function(args)
	if args.bang then
		vim.b.disable_autoformat = true
		vim.notify("Autoformat disabled for this buffer")
	else
		vim.g.disable_autoformat = true
		vim.notify("Autoformat disabled globally")
	end
end, {
	bang = true,
	desc = "Disable format on save",
})

vim.api.nvim_create_user_command("FormatEnable", function()
	vim.g.disable_autoformat = false
	vim.b.disable_autoformat = false
	vim.notify("Autoformat enabled")
end, {
	desc = "Enable format on save",
})

lint.linters_by_ft = {
	javascript = { "eslint_d" },
	javascriptreact = { "eslint_d" },
	typescript = { "eslint_d" },
	typescriptreact = { "eslint_d" },

	python = { "ruff" },
	lua = { "selene" },
	sh = { "shellcheck" },
}

local lint_group = vim.api.nvim_create_augroup("UserLint", {
	clear = true,
})

vim.api.nvim_create_autocmd({
	"BufWritePost",
	"InsertLeave",
}, {
	group = lint_group,
	callback = function()
		if vim.bo.buftype == "" then
			lint.try_lint()
		end
	end,
})

vim.api.nvim_create_autocmd("BufEnter", {
	group = lint_group,
	callback = function()
		vim.defer_fn(function()
			if vim.api.nvim_buf_is_valid(0) and vim.bo.buftype == "" then
				lint.try_lint()
			end
		end, 100)
	end,
})

require("flash").setup({
	labels = "asdfghjklqwertyuiopzxcvbnm",

	modes = {
		search = {
			enabled = true,
		},

		char = {
			enabled = true,
			jump_labels = true,
		},
	},
})

require("todo-comments").setup({
	signs = true,

	highlight = {
		keyword = "bg",
		after = "",
	},
})

require("trouble").setup({
	auto_preview = false,
	focus = true,
	follow = true,

	win = {
		border = "rounded",
	},
})

vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", {
	desc = "Diagnostics",
})

vim.keymap.set("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", {
	desc = "Buffer diagnostics",
})

vim.keymap.set("n", "<leader>xt", "<cmd>Trouble todo toggle<cr>", {
	desc = "TODOs",
})

vim.keymap.set({ "n", "x", "o" }, "s", function()
	require("flash").jump()
end, {
	desc = "Flash jump",
})

vim.keymap.set({ "n", "x", "o" }, "S", function()
	require("flash").treesitter()
end, {
	desc = "Flash Treesitter",
})
