vim.pack.add({
	{ src = "https://github.com/akinsho/toggleterm.nvim" },
	{ src = "https://github.com/mfussenegger/nvim-dap" },
	{ src = "https://github.com/rcarriga/nvim-dap-ui" },
	{ src = "https://github.com/nvim-neotest/nvim-nio" },
})

local terminal = require("toggleterm")
local dap = require("dap")
local dapui = require("dapui")

terminal.setup({
	size = 15,
	open_mapping = [[<c-\>]],
	hide_numbers = true,
	shade_terminals = true,
	shading_factor = 2,
	direction = "float",
	float_opts = {
		border = "rounded",
	},
	autochdir = true,
})

dapui.setup({
	layouts = {
		{
			elements = {
				{ id = "scopes", size = 0.35 },
				{ id = "breakpoints", size = 0.2 },
				{ id = "stacks", size = 0.25 },
				{ id = "watches", size = 0.2 },
			},
			size = 40,
			position = "left",
		},
		{
			elements = {
				{ id = "repl", size = 0.5 },
				{ id = "console", size = 0.5 },
			},
			size = 10,
			position = "bottom",
		},
	},
	floating = {
		border = "rounded",
	},
})

dap.listeners.after.event_initialized["dapui_config"] = function()
	dapui.open()
end

dap.listeners.before.event_terminated["dapui_config"] = function()
	dapui.close()
end

dap.listeners.before.event_exited["dapui_config"] = function()
	dapui.close()
end

vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<cr>", {
	desc = "Toggle terminal",
})

vim.keymap.set("n", "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", {
	desc = "Floating terminal",
})

vim.keymap.set("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>", {
	desc = "Vertical terminal",
})

vim.keymap.set("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", {
	desc = "Horizontal terminal",
})

vim.keymap.set("n", "<F5>", dap.continue, {
	desc = "Debug continue",
})

vim.keymap.set("n", "<F9>", dap.toggle_breakpoint, {
	desc = "Toggle breakpoint",
})

vim.keymap.set("n", "<F10>", dap.step_over, {
	desc = "Debug step over",
})

vim.keymap.set("n", "<F11>", dap.step_into, {
	desc = "Debug step into",
})

vim.keymap.set("n", "<S-F11>", dap.step_out, {
	desc = "Debug step out",
})

vim.keymap.set("n", "<S-F5>", dap.terminate, {
	desc = "Terminate debug",
})

vim.keymap.set("n", "<leader>du", dapui.toggle, {
	desc = "Toggle debug UI",
})

vim.keymap.set("n", "<leader>dr", dap.repl.open, {
	desc = "Debug REPL",
})

vim.keymap.set({ "n", "v" }, "<leader>de", function()
	dapui.eval()
end, {
	desc = "Evaluate expression",
})

vim.keymap.set("n", "<leader>dc", dap.run_to_cursor, {
	desc = "Run to cursor",
})

vim.keymap.set("n", "<leader>dl", dap.run_last, {
	desc = "Run last debug",
})
