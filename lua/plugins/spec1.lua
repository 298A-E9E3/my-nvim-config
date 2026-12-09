return {
    {
        'nvim-tree/nvim-web-devicons',
        opts = {
            override = {
                jinja2 = {
                    icon = "",
                    color = "#7E0C1B",
                    cterm_color = "52",
                    name = "Jinja2"
                }
            }


        }
    },
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            -- "nvim-tree/nvim-web-devicons", -- optional, but recommended
        },
        lazy = false, -- neo-tree will lazily load itself
    },
    {
        'nvim-lualine/lualine.nvim',
        opts = {
            extensions = {"nvim-tree", "chadtree", "neo-tree"},
            options = {
                theme = 'tokyonight'
            }
        }
    },
    {
        "ms-jpq/chadtree",
        branch = "chad",
        build = "python3 -m chadtree deps",
        enabled = false
    },
    {
        "jake-stewart/multicursor.nvim",
        branch = "1.0",
    },

    -- {
    --     'nvim-treesitter/nvim-treesitter',
    --     lazy = false,
    --     build = ':TSUpdate',
    --     config = function ()
    --         -- vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    --         -- vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    --         vim.api.nvim_create_autocmd("FileType", {
    --             pattern = { "*" },
    --             callback = function()
    --                 local filetype = vim.bo.filetype
    --                 if filetype and filetype ~= "" then
    --                     local success = pcall(function()
    --                         vim.treesitter.start()
    --                     end)
    --                     if not success then
    --                         return
    --                     end
    --                 end
    --             end,
    --         })
    --     end
    -- },
    -- {
    --     "nvim-treesitter/nvim-treesitter-textobjects",
    --
    --     -- https://tduyng.com/blog/neovim-highlight-syntax/
    --     opts = {
    --         select = {
    --             enable = true,
    --             lookahead = true,
    --             selection_modes = {
    --                 ["@parameter.outer"] = "v", -- charwise
    --                 ["@function.outer"] = "V", -- linewise
    --                 ["@class.outer"] = "<c-v>", -- blockwise
    --             },
    --             include_surrounding_whitespace = false,
    --         },
    --         move = {
    --             enable = true,
    --             set_jumps = true,
    --         }
    --     },
    --     config = function ()
    --         -- SELECT keymaps
    --         local sel = require("nvim-treesitter-textobjects.select")
    --         for _, map in ipairs({
    --             { { "x", "o" }, "af", "@function.outer" },
    --             { { "x", "o" }, "if", "@function.inner" },
    --             { { "x", "o" }, "ac", "@class.outer" },
    --             { { "x", "o" }, "ic", "@class.inner" },
    --             { { "x", "o" }, "aa", "@parameter.outer" },
    --             { { "x", "o" }, "ia", "@parameter.inner" },
    --             { { "x", "o" }, "ad", "@comment.outer" },
    --             { { "x", "o" }, "as", "@statement.outer" },
    --         }) do
    --             vim.keymap.set(map[1], map[2], function()
    --                 sel.select_textobject(map[3], "textobjects")
    --             end, { desc = "Select " .. map[3] })
    --         end
    --
    --         -- MOVE keymaps
    --         local mv = require("nvim-treesitter-textobjects.move")
    --         for _, map in ipairs({
    --             { { "n", "x", "o" }, "]m", mv.goto_next_start, "@function.outer" },
    --             { { "n", "x", "o" }, "[m", mv.goto_previous_start, "@function.outer" },
    --             { { "n", "x", "o" }, "]]", mv.goto_next_start, "@class.outer" },
    --             { { "n", "x", "o" }, "[[", mv.goto_previous_start, "@class.outer" },
    --             { { "n", "x", "o" }, "]M", mv.goto_next_end, "@function.outer" },
    --             { { "n", "x", "o" }, "[M", mv.goto_previous_end, "@function.outer" },
    --             { { "n", "x", "o" }, "]o", mv.goto_next_start, { "@loop.inner", "@loop.outer" } },
    --             { { "n", "x", "o" }, "[o", mv.goto_previous_start, { "@loop.inner", "@loop.outer" } },
    --         }) do
    --             local modes, lhs, fn, query = map[1], map[2], map[3], map[4]
    --             -- build a human-readable desc
    --             local qstr = (type(query) == "table") and table.concat(query, ",") or query
    --             vim.keymap.set(modes, lhs, function()
    --                 fn(query, "textobjects")
    --             end, { desc = "Move to " .. qstr })
    --         end
    --     end
    -- },
    {
        "hiphish/rainbow-delimiters.nvim",
        config = function ()
            local g = vim.g
            g.rainbow_delimiters = {
                highlight = {
                    'RainbowDelimiterYellow',
                    'RainbowDelimiterRed',
                    'RainbowDelimiterBlue',
                },
            }
        end

    },
    {
        "mfussenegger/nvim-dap",
        config = function ()
            local dap = require('dap')
            dap.adapters.codelldb = {
                type = "executable",
                command = "codelldb", -- or if not in $PATH: "/absolute/path/to/codelldb"

                -- On windows you may have to uncomment this:
                -- detached = false,
            }
            dap.configurations.cpp = {
                {
                    name = "Launch file",
                    type = "codelldb",
                    request = "launch",
                    program = function()
                        return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
                    end,
                    cwd = '${workspaceFolder}',
                    stopOnEntry = false,
                },
            }
            dap.configurations.c = dap.configurations.cpp
            dap.configurations.rust = dap.configurations.cpp
        end
    },
    {"rcarriga/nvim-dap-ui"},
    {"neoclide/coc.nvim", branch = 'release', enabled =false},

    {
        'MeanderingProgrammer/render-markdown.nvim',
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' },            -- if you use the mini.nvim suite
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
        ---@module 'render-markdown'
        ---@type render.md.UserConfig
        opts = {},
        lazy = false,
        ft = {"markdown", "md"}
    },
    {
        "numToStr/Comment.nvim"
    },
    {"michaeljsmith/vim-indent-object"},
    {
        "AndrewRadev/inline_edit.vim",
        lazy = true,
        cmd = { "InlineEdit" },
        keys = {
            { "<leader>cI", "<cmd>InlineEdit<cr>", desc = "Inline Edit (JS inside <script> html)" },
        },
        -- config = true,
    },
            {
                "windwp/nvim-ts-autotag",
                opts = {
                    opts = {
                        -- Defaults
                        enable_close = true, -- Auto close tags
                        enable_rename = true, -- Auto rename pairs of tags
                        enable_close_on_slash = false -- Auto close on trailing </
                    },
                }
            },
            {
                "nat-418/boole.nvim",
                enabled=false,
                opts = {
                    mappings = {
                        increment = '<C-a>',
                        decrement = '<C-x>'
                    },
                    -- User defined loops
                    additions = {
                        {"\"","'"}
                    },
                    allow_caps_additions = {
                        {'enable', 'disable'},
                        {'true', 'false'}
                    }
                }
            },
            {
                "monaqa/dial.nvim",
                opts = {

                },
                config = function ()
                    vim.keymap.set("n", "<C-a>", function()
                        require("dial.map").manipulate("increment", "normal")
                    end)
                    vim.keymap.set("n", "<C-x>", function()
                        require("dial.map").manipulate("decrement", "normal")
                    end)
                    vim.keymap.set("n", "g<C-a>", function()
                        require("dial.map").manipulate("increment", "gnormal")
                    end)
                    vim.keymap.set("n", "g<C-x>", function()
                        require("dial.map").manipulate("decrement", "gnormal")
                    end)
                    vim.keymap.set("x", "<C-a>", function()
                        require("dial.map").manipulate("increment", "visual")
                    end)
                    vim.keymap.set("x", "<C-x>", function()
                        require("dial.map").manipulate("decrement", "visual")
                    end)
                    vim.keymap.set("x", "g<C-a>", function()
                        require("dial.map").manipulate("increment", "gvisual")
                    end)
                    vim.keymap.set("x", "g<C-x>", function()
                        require("dial.map").manipulate("decrement", "gvisual")
                    end)

                    -- Custom groups
                    local augend = require("dial.augend")
                    require("dial.config").augends:register_group{
                        default = {
                            augend.integer.alias.decimal,
                            augend.integer.alias.hex,
                            augend.date.alias["%Y/%m/%d"],
                            -- hex colors (e.g. #1A1A1A, #EEFEFE, etc.)
                            augend.hexcolor.new{
                                case = "prefer_upper"
                            },
                            augend.constant.new{
                                elements = {"true", "false"},
                                word = true,
                                cyclic = true,
                            },
                            augend.constant.new{
                                elements = {"True", "False"},
                                word = true,
                                cyclic = true,
                            },
                        },
                    }
                end
            },
            {
                "uga-rosa/ccc.nvim",
                opts = {

                }
            },
            {
                'nvim-telescope/telescope.nvim', version = '*',
                dependencies = {
                    'nvim-lua/plenary.nvim',
                    -- optional but recommended
                    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
                },
                config = function ()
                    local builtin = require('telescope.builtin')
                    vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
                    vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
                    vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
                    vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
                end
            },
            {
                "folke/trouble.nvim",
                opts = {}, -- for default options, refer to the configuration section for custom setup.
                cmd = "Trouble",
                keys = {
                    {
                        "<leader>xx",
                        "<cmd>Trouble diagnostics toggle<cr>",
                        desc = "Diagnostics (Trouble)",
                    },
                    {
                        "<leader>xX",
                        "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
                        desc = "Buffer Diagnostics (Trouble)",
                    },
                    {
                        "<leader>cs",
                        "<cmd>Trouble symbols toggle focus=false<cr>",
                        desc = "Symbols (Trouble)",
                    },
                    {
                        "<leader>cl",
                        "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
                        desc = "LSP Definitions / references / ... (Trouble)",
                    },
                    {
                        "<leader>xL",
                        "<cmd>Trouble loclist toggle<cr>",
                        desc = "Location List (Trouble)",
                    },
                    {
                        "<leader>xQ",
                        "<cmd>Trouble qflist toggle<cr>",
                        desc = "Quickfix List (Trouble)",
                    },
                },
            },
            {
                "chentoast/marks.nvim",
                event = "VeryLazy",
                opts = {},
            },
            {
                "folke/which-key.nvim",
                event = "VeryLazy",
                opts = {
                    -- your configuration comes here
                    -- or leave it empty to use the default settings
                    -- refer to the configuration section below
                },
                keys = {
                    {
                        "<leader>?",
                        function()
                            require("which-key").show({ global = false })
                        end,
                        desc = "Buffer Local Keymaps (which-key)",
                    },
                },
            },
            {'akinsho/bufferline.nvim', cond = false, version = "*", dependencies = 'nvim-tree/nvim-web-devicons', opts = {}}
        }
