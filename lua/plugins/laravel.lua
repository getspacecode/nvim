-- lua/plugins/laravel.lua
local laravel = require("laravel")

laravel.setup({
	features = {
		pickers = { provider = "snacks" },
	},

	-- generates @method/@property doc-blocks in vendor/ so intelephense
	-- understands Model::create(), where(), etc.
	eloquent_generate_doc_blocks = true,

	-- tabs in the Artisan Hub. Setting this replaces the default list,
	-- so the other tabs are repeated here.
	extensions = {
		artisan_hub = {
			commands = {
				{ name = "Serve", cmd = "artisan serve --host=0.0.0.0 --port=8000" },
				{ name = "Assets", cmd = "npm run dev -- --host" },
				{ name = "Pail", cmd = "artisan pail --timeout=0" },
				{ name = "Logs", class = "laravel.extensions.artisan_hub.log_command" },
			},
		},
	},

	-- shows up in the custom-commands picker
	user_commands = {
		artisan = {
			["serve (LAN)"] = {
				cmd = { "serve", "--host=0.0.0.0", "--port=8000" },
				desc = "Serve on 0.0.0.0:8000",
			},
			["fresh + seed"] = {
				cmd = { "migrate:fresh", "--seed" },
				desc = "Drop, re-migrate and seed",
			},
		},
		composer = {
			autoload = { cmd = { "dump-autoload" }, desc = "Regenerate the autoloader" },
		},
	},
})

-- keymaps
local map = function(lhs, fn, desc)
	vim.keymap.set("n", lhs, fn, { desc = "Laravel: " .. desc })
end

map("<leader>ll", function()
	Laravel.pickers.laravel()
end, "Main picker")
map("<leader>la", function()
	Laravel.pickers.artisan()
end, "Artisan")
map("<leader>lr", function()
	Laravel.pickers.routes()
end, "Routes")
map("<leader>lm", function()
	Laravel.pickers.make()
end, "Make")
map("<leader>lc", function()
	Laravel.pickers.commands()
end, "Custom commands")
map("<leader>lo", function()
	Laravel.pickers.resources()
end, "Resources")
map("<leader>lt", function()
	Laravel.commands.run("actions")
end, "Code actions")
map("<leader>lu", function()
	Laravel.commands.run("hub")
end, "Hub (serve/vite/pail/logs)")
map("<leader>lp", function()
	Laravel.commands.run("command_center")
end, "Command center")
map("<leader>lh", function()
	Laravel.run("artisan docs")
end, "Docs")
map("<leader>ls", function()
	Laravel.run("artisan serve --host=0.0.0.0 --port=8000")
end, "Serve now")
