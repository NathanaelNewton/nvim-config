return {
    -- navigation stuff
    {
        "nvim-telescope/telescope.nvim",
        tag = "0.1.6",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        config = function()
            local builtin = require("telescope.builtin")
            vim.keymap.set("n", "<leader>T", vim.cmd.Telescope)

            vim.keymap.set("n", "<leader>tt", function()
                builtin.find_files({ no_ignore = true })
            end, {})
            vim.keymap.set("n", "<leader>t<leader>", function()
                builtin.find_files({ no_ignore = true })
            end, {})
            vim.keymap.set("n", "<leader>tp", function()
                builtin.live_grep({ no_ignore = true })
            end, {})
            vim.keymap.set("n", "<leader>tf", builtin.current_buffer_fuzzy_find, {})
            vim.keymap.set("n", "<leader>ty", builtin.current_buffer_fuzzy_find, {})
            vim.keymap.set("n", "<leader>ts", builtin.treesitter, {})
            vim.keymap.set("n", "<leader>tT", builtin.filetypes, {})

            vim.keymap.set("n", "<leader>tb", builtin.buffers, {})
            vim.keymap.set("n", "<leader>tr", builtin.registers, {})
            vim.keymap.set("n", "<leader>to", builtin.oldfiles, {})
            vim.keymap.set("n", "<leader>tj", builtin.jumplist, {})
            vim.keymap.set("n", "<leader>t'", builtin.command_history, {})

            vim.keymap.set("n", "<leader>gf", builtin.git_files, {})
            vim.keymap.set("n", "<leader>gc", builtin.git_commits, {})

            vim.keymap.set("n", "<leader>tc", builtin.colorscheme, {})
            vim.keymap.set("n", "<leader>tm", builtin.colorscheme, {})

            vim.keymap.set("n", "<leader>t.", builtin.vim_options, {})

            require("telescope").setup({
                defaults = {
                    wrap_results = true,
                },
            })

            vim.api.nvim_create_autocmd("User", {
                pattern = "TelescopePreviewerLoaded",
                callback = function(_)
                    vim.wo.wrap = true
                end,
            })
        end,
    },
    {
        "theprimeagen/harpoon",
        config = function()
            local mark = require("harpoon.mark")
            local ui = require("harpoon.ui")

            vim.keymap.set("n", "<leader>hp", mark.add_file)
            vim.keymap.set("n", "<leader>hh", ui.toggle_quick_menu)

            vim.keymap.set("n", "<leader>1", function()
                ui.nav_file(1)
            end)
            vim.keymap.set("n", "<leader>2", function()
                ui.nav_file(2)
            end)
            vim.keymap.set("n", "<leader>3", function()
                ui.nav_file(3)
            end)
            vim.keymap.set("n", "<leader>4", function()
                ui.nav_file(4)
            end)
            vim.keymap.set("n", "<leader>5", function()
                ui.nav_file(5)
            end)
            vim.keymap.set("n", "<leader>6", function()
                ui.nav_file(6)
            end)
            vim.keymap.set("n", "<leader>7", function()
                ui.nav_file(7)
            end)
            vim.keymap.set("n", "<leader>8", function()
                ui.nav_file(8)
            end)
            vim.keymap.set("n", "<leader>9", function()
                ui.nav_file(9)
            end)

            vim.keymap.set("n", "<leader>ha", function()
                ui.nav_file(1)
            end)
            vim.keymap.set("n", "<leader>hb", function()
                ui.nav_file(2)
            end)
            vim.keymap.set("n", "<leader>hc", function()
                ui.nav_file(3)
            end)
            vim.keymap.set("n", "<leader>hd", function()
                ui.nav_file(4)
            end)
            vim.keymap.set("n", "<leader>he", function()
                ui.nav_file(5)
            end)
            vim.keymap.set("n", "<leader>hf", function()
                ui.nav_file(6)
            end)
            vim.keymap.set("n", "<leader>hg", function()
                ui.nav_file(7)
            end)
        end,
    },
    {
        "aaronik/treewalker.nvim",
        opts = {
            -- Whether to briefly highlight the node after jumping to it
            highlight = true,

            -- How long should above highlight last (in ms)
            highlight_duration = 250,

            -- The color of the above highlight. Must be a valid vim highlight group.
            -- (see :h highlight-group for options)
            highlight_group = "Visual",

            -- Whether to create a visual selection after a movement to a node.
            -- If true, highlight is disabled and a visual selection is made in
            -- its place.
            select = false,

            -- Whether to use vim.notify to warn when there are missing parsers or incorrect options
            notifications = true,

            -- Whether the plugin adds movements to the jumplist -- true | false | 'left'
            --  true: All movements more than 1 line are added to the jumplist. This is the default,
            --        and is meant to cover most use cases. It's modeled on how { and } natively add
            --        to the jumplist.
            --  false: Treewalker does not add to the jumplist at all
            --  "left": Treewalker only adds :Treewalker Left to the jumplist. This seems the most
            --          likely jump to cause location confusion, so use this to minimize writes
            --          to the jumplist, while maintaining some ability to go back.
            jumplist = true,
        },
    },
    {
        "smoka7/hop.nvim",
        version = "*",
        opts = {
            keys = "etovxqpdygfblzhckisuran",
        },
    },
}
