vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set("n", "<leader>lm", function()
	if vim.o.background == 'light'
	then
		vim.o.background = 'dark'
	else
		vim.o.background = 'light'
	end
end)
