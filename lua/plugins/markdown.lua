return {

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
            ui = { enable = false }

        }
    },

    {
        'MeanderingProgrammer/render-markdown.nvim',
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' },
        opts = {
            completions = { lsp = { enabled = true } },
            injections = {
                gitcommit = {
                    enabled = true,
                    query = [[
		    ((message) @injection.content
		    (#set! injection.combined)
		    (#set! injection.include-children)
		    (#set! injection.language "markdown"))
		    ]],
                },
            },
            pipe_table = {
                enabled = true,
                render_modes = false,
                preset = 'round',
            },
            code = {
                enabled = true,
                render_modes = false,
                sign = true,
                conceal_delimiters = true,
                language = true,
                position = 'left',
                language_icon = true,
                language_name = true,
                language_info = true,
                language_pad = 0,
                disable_background = { 'diff' },
                width = 'full',
                left_margin = 0,
                left_pad = 0,
                right_pad = 0,
                min_width = 0,
                border = 'hide',
                language_border = '█',
                above = '▄',
                below = '▀',
                inline = true,
                inline_left = '',
                inline_right = '',
                inline_pad = 0,
                priority = 140,
                style = 'full',
            },
            markdown = {
                disable = true,
                directives = {
                    { id = 17, name = 'conceal_lines' },
                    { id = 18, name = 'conceal_lines' },
                }
            }
        }
    }
}
