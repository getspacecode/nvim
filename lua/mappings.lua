local modules = require("modules")

local function map(mode, keys, action, desc)
	desc = desc or ""
	local opts = {
		noremap = true,
		silent = true,
		desc = desc,
	}

	vim.keymap.set(mode, keys, action, opts)
end

local M = {}
M.map = map

-- =========================================================
-- GENERAL
-- =========================================================

M.general = function()
	-- Insert-mode movement
	map("i", "<C-h>", "<Left>", "Move left")
	map("i", "<C-j>", "<Down>", "Move down")
	map("i", "<C-k>", "<Up>", "Move up")
	map("i", "<C-l>", "<Right>", "Move right")
	map("n", "<leader>ut", "<cmd>Themery<CR>", "Theme picker")
	-- Escape insert mode
	map("i", "jk", "<Esc>", "Escape insert mode")
	map("i", "<C-c>", "<Esc>", "Escape insert mode")

	-- Clear search highlight
	map("n", "<C-c>", "<cmd>noh<CR>", "Clear search highlight")

	-- Save
	map("n", "<C-s>", "<cmd>update<CR>", "Save file")

	-- =======================================================
	-- SPLITS
	-- =======================================================

	map("n", "<C-h>", "<C-w>h", "Move to left split")
	map("n", "<C-j>", "<C-w>j", "Move to bottom split")
	map("n", "<C-k>", "<C-w>k", "Move to top split")
	map("n", "<C-l>", "<C-w>l", "Move to right split")

	-- Resize splits
	map("n", "<A-h>", ":vertical resize -2<CR>", "Decrease split width")
	map("n", "<A-l>", ":vertical resize +2<CR>", "Increase split width")
	map("n", "<A-j>", ":resize -2<CR>", "Decrease split height")
	map("n", "<A-k>", ":resize +2<CR>", "Increase split height")

	-- =======================================================
	-- BUFFERS
	-- =======================================================

	map("n", "<Tab>", "<cmd>bnext<CR>", "Next buffer")
	map("n", "<S-Tab>", "<cmd>bprevious<CR>", "Previous buffer")

	-- =======================================================
	-- CENTERED SCROLLING
	-- =======================================================

	map("n", "<C-d>", "<C-d>zz", "Scroll down")
	map("n", "<C-u>", "<C-u>zz", "Scroll up")
	map("n", "n", "nzzzv", "Next search result")
	map("n", "N", "Nzzzv", "Previous search result")

	-- =======================================================
	-- PASTE WITHOUT MOVING CURSOR
	-- =======================================================

	map("n", "p", function()
		local row, col = unpack(vim.api.nvim_win_get_cursor(0))
		vim.cmd("put")
		vim.api.nvim_win_set_cursor(0, { row + 1, col })
	end, "Paste below without moving cursor")

	-- =======================================================
	-- QUICK HELP / SEARCH
	-- =======================================================

	map("v", "??", 'y:h <C-R>"<CR>', "Search Vim help")
	map("v", "?/", 'y:/ <C-R>"<CR>', "Search buffer")

	-- =======================================================
	-- QUICK COMMANDS
	-- =======================================================

	map("n", "<leader>qq", "<cmd>qa<CR>", "Quit Neovim")
	map("n", "<leader>w", "<cmd>update<CR>", "Save file")
end

-- =========================================================
-- MINI.NVIM
-- =========================================================

M.mini = function()
	local minipick = require("mini.pick")
	local miniextra = require("mini.extra")
	local minivisits = require("mini.visits")
	local minidiff = require("mini.diff")
	local minifiles = require("mini.files")
	local minibuferremove = require("mini.bufremove")

	local builtin = minipick.builtin

	-- =======================================================
	-- FIND
	-- =======================================================

	map("n", "<leader>ff", function()
		builtin.files()
	end, "Find files")

	map("n", "<leader>fw", function()
		builtin.grep_live()
	end, "Live grep")

	map("n", "<leader>fb", function()
		builtin.buffers()
	end, "Find buffers")

	map("n", "<leader>fr", function()
		builtin.resume()
	end, "Resume picker")

	-- =======================================================
	-- FILE EXPLORER
	-- =======================================================

	map("n", "<leader>e", function()
		if minifiles.get_explorer_state() then
			minifiles.close()
		else
			minifiles.open()
		end
	end, "Toggle file explorer")

	-- =======================================================
	-- BUFFER
	-- =======================================================

	map("n", "<leader>bd", function()
		minibuferremove.delete()
	end, "Delete buffer")

	-- =======================================================
	-- TODO / VISITS
	-- =======================================================
	map("n", "<A-s>", function()
		miniextra.pickers.visit_paths({
			filter = "todo",
		})
	end, "Find TODO files")

	map("n", "<A-a>", function()
		minivisits.add_label("todo")
	end, "Add TODO label")

	map("n", "<A-A>", function()
		minivisits.remove_label()
	end, "Remove visit label")

	-- =======================================================
	-- GIT
	-- =======================================================

	map("n", "<leader>gc", function()
		miniextra.pickers.git_commits()
	end, "Git commits")

	map("n", "<leader>gh", function()
		miniextra.pickers.git_hunks()
	end, "Git hunks")

	map("n", "<leader>dp", function()
		miniextra.pickers.diagnostic()
	end, "Diagnostics")

	map("n", "<leader>td", function()
		minidiff.toggle_overlay(0)
	end, "Toggle git diff")
end

-- =========================================================
-- MISC
-- =========================================================

M.misc = function()
	map("n", "<leader>tn", function()
		modules.toggle_numbering()
	end, "Toggle line numbers")

	map("n", "<leader>tf", function()
		modules.toggle_flow()
	end, "Toggle flow")
end

-- =========================================================
-- LSP
-- =========================================================

M.lsp = function()
	local minipick = require("mini.pick")

	-- Use mini.pick for vim.ui.select
	vim.ui.select = minipick.ui_select

	-- =======================================================
	-- DIAGNOSTICS
	-- =======================================================

	map("n", "dn", function()
		vim.diagnostic.jump({
			count = 1,
			float = true,
		})
	end, "Next diagnostic")

	map("n", "dp", function()
		vim.diagnostic.jump({
			count = -1,
			float = true,
		})
	end, "Previous diagnostic")

	map("n", "<leader>ds", vim.diagnostic.setloclist, "Diagnostics location list")

	map("n", "<leader>df", function()
		vim.diagnostic.open_float({
			border = vim.g.border_style,
		})
	end, "Show diagnostic")

	-- =======================================================
	-- LSP
	-- =======================================================

	map("n", "<leader>ld", vim.lsp.buf.definition, "Go to definition")
	map("n", "<leader>lh", vim.lsp.buf.declaration, "Go to declaration")
	map("n", "<leader>lt", vim.lsp.buf.type_definition, "Go to type definition")
	map("n", "<leader>li", vim.lsp.buf.implementation, "Go to implementation")
	map("n", "<leader>lr", vim.lsp.buf.references, "Find references")

	map({ "n", "v" }, "<leader>la", vim.lsp.buf.code_action, "Code action")

	map("n", "<leader>lf", function()
		vim.lsp.buf.format({
			async = true,
		})
	end, "Format")

	map("n", "<leader>lc", vim.lsp.buf.rename, "Rename")

	-- Hover
	vim.api.nvim_create_autocmd("LspAttach", {
		callback = function(event)
			vim.keymap.set("n", "<leader>k", function()
				vim.lsp.buf.hover({
					border = "rounded",
				})
			end, {
				buffer = event.buf,
				desc = "LSP hover",
			})
		end,
	})
end
vim.api.nvim_create_autocmd("User", {
	pattern = "MiniFilesBufferCreate",
	callback = function(args)
		local buf_id = args.data.buf_id

		vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
			buffer = buf_id,
			callback = function()
				local entry = MiniFiles.get_fs_entry(buf_id)

				if not entry then
					return
				end

				local show_preview = entry.fs_type == "file"

				MiniFiles.config.windows.preview = show_preview
				MiniFiles.refresh({ windows = { preview = show_preview } })
			end,
		})
	end,
})
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
	callback = function()
		vim.treesitter.start()
	end,
})
-- Toggle terminal
vim.keymap.set("n", "<C-\\>", "<cmd>ToggleTerm<CR>", {
	desc = "Toggle terminal",
})

vim.keymap.set("t", "<C-\\>", "<cmd>ToggleTerm<CR>", {
	desc = "Close terminal",
})
local mapp = vim.keymap.set
mapp("n", "<leader>ll", function()
	Laravel.pickers.laravel()
end, { desc = "Laravel: Picker" })
mapp("n", "<leader>la", function()
	Laravel.pickers.artisan()
end, { desc = "Laravel: Artisan" })
mapp("n", "<leader>lr", function()
	Laravel.pickers.routes()
end, { desc = "Laravel: Routes" })
mapp("n", "<leader>lm", function()
	Laravel.pickers.make()
end, { desc = "Laravel: Make" })
mapp("n", "<leader>lu", function()
	Laravel.commands.run("hub")
end, { desc = "Laravel: Artisan Hub" })
return M
