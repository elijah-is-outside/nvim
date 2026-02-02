local builtin = require("telescope.builtin")

vim.keymap.set("n", '<leader>pf', function()
	builtin.find_files({ find_command = { "rg", "--files" } })
end, {}
)

--File search without searching the /mnt/c path and includes hidden files
vim.keymap.set("n", '<leader>pfl', function()
	builtin.find_files({ find_command = { "rg", "--files", "-.", "-g", '!mnt/c/**' } })
end, {}
)
vim.keymap.set('n', '<C-p>', builtin.git_files, {})

--Live greps the current directory
vim.keymap.set("n", '<leader>ps', builtin.live_grep, {})

--Live greps without searching the /mnt/c path and includes hidden files
vim.keymap.set("n", '<leader>psl', function()
	builtin.live_grep({ additional_args = { "-.", "-g", '!/mnt/c/**' } })
end, {}
)
