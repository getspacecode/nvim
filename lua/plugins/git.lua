vim.pack.add({
	{ src = "https://github.com/kdheepak/lazygit.nvim" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
})
vim.g.lazygit_floating_window_scaling_factor = 0.95
vim.g.lazygit_floating_window_winblend = 0
vim.g.lazygit_floating_window_border_chars = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" }
vim.g.lazygit_use_neovim_remote = 1
vim.keymap.set("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "Open Git" })
