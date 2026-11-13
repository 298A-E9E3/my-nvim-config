return {
    {
        "folke/tokyonight.nvim",
        priority = 1000,
        opts = {
            style = "night",
            -- on_colors = function(colors)
            --     colors["@variable"] = colors.blue0;
            -- end,
            on_highlights = function(highlights, colors)
                highlights["@variable"].fg = colors.teal
                highlights["@lsp.type.variable"].fg = colors.teal
            end,
        }
    },
    {
        "Mofiqul/vscode.nvim",
        enabled = false,
        opts={
            -- Alternatively set style in setup
            -- style = 'light'

            -- Enable transparent background
            transparent = true,

            -- Enable italic comment
            italic_comments = true,

            -- Enable italic inlay type hints
            italic_inlayhints = true,

            -- Underline `@markup.link.*` variants
            underline_links = true,

            -- Disable nvim-tree background color
            disable_nvimtree_bg = true,

            -- Apply theme colors to terminal
            terminal_colors = true,

            -- Override colors (see ./lua/vscode/colors.lua)
            color_overrides = {
                vscLineNumber = '#FFFFFF',
            },

            -- Override highlight groups (see ./lua/vscode/theme.lua)
            group_overrides = {
                -- this supports the same val table as vim.api.nvim_set_hl
                -- use colors from this colorscheme by requiring vscode.colors!
                -- Use of this line will require moving from opts to a function so that c cna be defined with this line:
                -- local c = require('vscode.colors').get_colors()
                -- Cursor = { fg=c.vscDarkBlue, bg=c.vscLightGreen, bold=true },
            }
        }},
        {
            "sphamba/smear-cursor.nvim",
            cond = not(vim.g.neovide) and false,
            opts = {},
        },
        {
            "karb94/neoscroll.nvim",
            cond = false,
            opts = {},
        }
    }
