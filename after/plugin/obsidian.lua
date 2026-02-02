local client = require("obsidian").get_client()

vim.keymap.set("n", "<leader>ot", ":ObsidianToday<CR>")

vim.keymap.set("v", "<leader>oy", ":ObsidianExtractNote<CR>")
