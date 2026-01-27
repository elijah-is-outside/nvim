local builtin = require("telescope.builtin")

vim.keymap.set("n", '<leader>pfa', function()
	builtin.find_files()
end, {}
)

vim.keymap.set("n", '<leader>pff', function()
	builtin.find_files({find_command={"rg","--files","-g","!mnt/c/**","."}})
end, {}
)

vim.keymap.set('n', '<C-p>', builtin.git_files, {})
vim.keymap.set("n", '<leader>psa', builtin.live_grep, {})
vim.keymap.set("n", '<leader>pss', function()
	builtin.live_grep({additional_args = {"-g","!/mnt/c/*"}})
end, {}
)
