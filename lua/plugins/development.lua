vim.pack.add({
	{
		src = "https://github.com/JavaHello/spring-boot.nvim",
		version = "218c0c26c14d99feca778e4d13f5ec3e8b1b60f0",
	},
	{
		src = "https://github.com/MunifTanjim/nui.nvim",
	},
	{
		src = "https://github.com/nvim-java/nvim-java",
	},
})

require("java").setup()

vim.lsp.enable("jdtls")

vim.keymap.set("n", "<leader>jr", function()
	require("java").runner.built_in.run_app({})
end, { desc = "Run Java application" })

vim.keymap.set("n", "<leader>js", function()
	require("java").runner.built_in.stop_app()
end, { desc = "Stop Java application" })

vim.keymap.set("n", "<leader>jl", function()
	require("java").runner.built_in.toggle_logs()
end, { desc = "Java application logs" })

vim.keymap.set("n", "<leader>jb", function()
	require("java").build.build_workspace()
end, { desc = "Build Java workspace" })

vim.keymap.set("n", "<leader>jt", function()
	require("java").test.run_current_class()
end, { desc = "Run Java test class" })

vim.keymap.set("n", "<leader>jT", function()
	require("java").test.debug_current_class()
end, { desc = "Debug Java test class" })

vim.keymap.set("n", "<leader>jo", function()
	require("java").refactor.extract_method()
end, { desc = "Extract Java method" })

vim.keymap.set("n", "<leader>jv", function()
	require("java").refactor.extract_variable()
end, { desc = "Extract Java variable" })

vim.keymap.set("n", "<leader>jc", function()
	require("java").refactor.extract_constant()
end, { desc = "Extract Java constant" })

vim.api.nvim_create_autocmd("FileType", {
	pattern = "java",
	callback = function()
		vim.opt_local.expandtab = false
		vim.opt_local.shiftwidth = 4
		vim.opt_local.tabstop = 4
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
	},
	callback = function()
		vim.opt_local.shiftwidth = 2
		vim.opt_local.tabstop = 2
		vim.opt_local.iskeyword:append("-")
	end,
})
