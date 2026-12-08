if vim.loader then
	vim.loader.enable()
end
vim.pack.add(require("plugins.specs"), {
	load = true,
})
require("opts").initial()

require("plugins.cpt")
require("plugins.lazydev")
require("plugins.mini")
require("plugins.blink")
require("plugins.snacks")
require("plugins.misc")
require("plugins.themes")
require("plugins.themery")
require("plugins.ui")
require("plugins.coding")
require("plugins.git")
require("plugins.tools")
require("plugins.development")
require("plugins.lsp")

require("plugins.laravel")

require("opts").final()
require("mappings").general()
require("mappings").misc()
require("lsp")
