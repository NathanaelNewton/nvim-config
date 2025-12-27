return { -- test comment
    {
        dir = "/home/nathanael/.config/nvim/nathanael/biscuit-nvim",
        name = "biscuit-nvim",
    },
    "morhetz/gruvbox",
    "rktjmp/lush.nvim",
    "rebelot/kanagawa.nvim",
    "sho-87/kanagawa-paper.nvim",
    "f4z3r/gruvbox-material.nvim",
    "rose-pine/neovim",
    "metalelf0/jellybeans-nvim",
    "slugbyte/lackluster.nvim",
    "austinliuigi/smoke.nvim",
    "aktersnurra/no-clown-fiesta.nvim",
    "ribru17/bamboo.nvim",
    "bettervim/yugen.nvim",
    "lmburns/kimbox",
    "rmehri01/onenord.nvim",
    "gbprod/nord.nvim",
    "AlexvZyl/nordic.nvim",
    "neanias/everforest-nvim",
    "craftzdog/solarized-osaka.nvim",
    {
        "maxmx03/solarized.nvim",
        lazy = false,
        priority = 1000,
        opts = {},
        config = function(_, opts)
            vim.o.termguicolors = true
            vim.o.background = 'light'
            require('solarized').setup(opts)
            vim.cmd.colorscheme 'solarized'
        end,
    },
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {},
    },
    { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
}
