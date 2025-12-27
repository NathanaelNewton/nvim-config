return {
    "nvim-tree/nvim-web-devicons",
    { "akinsho/toggleterm.nvim", version = "*", config = true },
    "stevearc/oil.nvim",
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        opts = {
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
            bigfile = { enabled = false },
            indent = { enabled = true },
            input = { enabled = true },
            picker = { enabled = true },
            quickfile = { enabled = true },
            scope = { enabled = true },
            statuscolumn = { enabled = true },
            words = { enabled = true },
        },
    },

    "romainl/vim-cool",
    "myusuf3/numbers.vim",
    {
        "nvim-lualine/lualine.nvim",
        -- dependencies = {
        --     "nvim-tree/nvim-web-devicons",
        --     lazy = true,
        -- },
        config = function()
            require("lualine").setup({
                sections = {
                    lualine_a = { "mode" },
                    lualine_b = { "filename" },
                    lualine_c = {},
                    lualine_x = {
                        "searchcount",
                        "selectioncount",
                        {
                            "diagnostics",
                            sources = { "nvim_diagnostic" },
                            sections = { "error", "warn", "info", "hint" },
                            diagnostics_color = {
                                error = "DiagnosticError",
                                warn = "DiagnosticWarn",
                                info = "DiagnosticInfo",
                                hint = "DiagnosticHint",
                            },
                            symbols = { error = "■ ", warn = "■ ", info = "■ ", hint = "■ " },
                            colored = true, -- displays diagnostics status in color if set to true
                            update_in_insert = false, -- update diagnostics in insert mode
                            always_visible = false, -- show diagnostics even if there are none
                        },
                    },
                    lualine_y = { "progress" },
                    lualine_z = { "location" },
                },
                inactive_sections = {
                    lualine_a = {},
                    lualine_b = {},
                    lualine_c = {},
                    lualine_x = { "filename" },
                    lualine_y = {},
                    lualine_z = {},
                },
            })
        end,
    },

    -- colours
    { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
}
