-- lua/plugins/specs.lua
local gh = function(repo)
	return "https://github.com/" .. repo
end

return {
	{ src = gh("MunifTanjim/nui.nvim") },
	{ src = gh("nvim-lua/plenary.nvim") },
	{ src = gh("nvim-neotest/nvim-nio") },
	{ src = gh("nvim-telescope/telescope.nvim") },
	{ src = gh("tpope/vim-dotenv") },
	{ src = gh("kevinhwang91/promise-async") }, -- This is the key missing piece
	{ src = gh("adalessa/laravel.nvim") },
}
