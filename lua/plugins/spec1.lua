return {
	{
		"ellisonleao/gruvbox.nvim", priority = 1000, config = true
	},

	{ "nvim-treesitter/nvim-treesitter", branch = 'master', lazy = false, build = ":TSUpdate" },

	{
		'nvim-telescope/telescope.nvim',
		tag = '0.1.8',
		dependencies = { 'nvim-lua/plenary.nvim' }
	},

	{
		'tpope/vim-fugitive'
	},
	{
		"christoomey/vim-tmux-navigator",
		lazy = false
	},
	{
		"epwalsh/obsidian.nvim",
		version = "*", -- recommended, use latest release instead of latest commit
		lazy = false,
		ft = "markdown",
		dependencies = {
			-- Required.
			"nvim-lua/plenary.nvim",
		},
		opts = {
			workspaces = {
				{ name = "work", path = "$workObs" },
			},
		}
	},

}
