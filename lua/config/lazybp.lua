local plugins = {

    {
        "williamboman/mason.nvim",
        dependencies = {
            "williamboman/mason-lspconfig",
        },
        config = function()
            local mason = require("mason")
            local mason_lspconfig = require("mason-lspconfig")
            mason.setup()
            mason_lspconfig.setup({
                ensure_installed = {
                    "pyright",
                    "lua_ls",
                    "clojure_lsp",
                    "biome",
                },
            })
        end,
        automatic_installation = true,
    },

    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = { "hrsh7th/cmp-nvim-lsp" },
        config = function()
            local lspconfig = require("lspconfig")
            local cmp_nvim_lsp = require("cmp_nvim_lsp")
            local keymap = vim.keymap

            local opts = { noremap = true, silent = true }

            local on_attach = function(_, bufnr)
                opts.buffer = bufnr
                -- set keybinds
                opts.desc = "Show LSP references"
                keymap.set("n", "gR", "<cmd>Telescope lsp_references<CR>", opts) -- show definition, references

                opts.desc = "Go to declaration"
                keymap.set("n", "gD", vim.lsp.buf.declaration, opts) -- go to declaration

                opts.desc = "Show LSP definitions"
                keymap.set("n", "gd", "<cmd>Telescope lsp_definitions<CR>", opts) -- show lsp definitions

                opts.desc = "Show LSP implementations"
                keymap.set("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts) -- show lsp implementations

                opts.desc = "Show LSP type definitions"
                keymap.set("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", opts) -- show lsp type definitions

                opts.desc = "See available code actions"
                keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts) -- see available code actions, in visual mode will apply to selection

                opts.desc = "Smart rename"
                keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- smart rename

                opts.desc = "Show buffer diagnostics"
                keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts) -- show  diagnostics for file

                opts.desc = "Show line diagnostics"
                keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts) -- show diagnostics for line

                opts.desc = "Go to previous diagnostic"
                keymap.set("n", "[d", vim.diagnostic.goto_prev, opts) -- jump to previous diagnostic in buffer

                opts.desc = "Go to next diagnostic"
                keymap.set("n", "]d", vim.diagnostic.goto_next, opts) -- jump to next diagnostic in buffer

                opts.desc = "Show documentation for what is under cursor"
                keymap.set("n", "K", vim.lsp.buf.hover, opts) -- show documentation for what is under cursor

                opts.desc = "Stop LSP"
                keymap.set("n", "<leader>ols", ":LspStop<CR>", opts)

                opts.desc = "Restart LSP"
                keymap.set("n", "<leader>olr", ":LspRestart<CR>", opts) -- mapping to restart lsp if necessary
            end

            local capabilities = cmp_nvim_lsp.default_capabilities()

            lspconfig["pyright"].setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })
            lspconfig["lua_ls"].setup({
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" },
                        },
                        workspace = {
                            checkThirdParty = false,
                        },
                    },
                },
            })
            lspconfig["clangd"].setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })
            lspconfig["clojure_lsp"].setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })
            lspconfig["biome"].setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })
        end,
    },

    "hrsh7th/cmp-nvim-lsp-signature-help",
    "Dan7h3x/signup.nvim",

    --autocomplete
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-cmdline",
    "hrsh7th/nvim-cmp",
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = true,
        -- use opts = {} for passing setup options
        -- this is equivalent to setup({}) function
    },

    -- editing
    "SirVer/ultisnips",
    "quangnguyen30192/cmp-nvim-ultisnips",
    "tpope/vim-surround",
    "tpope/vim-commentary",
    "tpope/vim-repeat",

    -- navigation stuff
    { "nvim-telescope/telescope.nvim", tag = "0.1.6", dependencies = {
        "nvim-lua/plenary.nvim",
    } },
    "theprimeagen/harpoon",
    {
        "smoka7/hop.nvim",
        version = "*",
        opts = {
            keys = "etovxqpdygfblzhckisuran",
        },
    },

    -- util
    "mbbill/undotree",
    "RishabhRD/popfix",
    "RishabhRD/nvim-cheat.sh",

    -- ui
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
            bigfile = { enabled = true },
            indent = { enabled = true },
            input = { enabled = true },
            picker = { enabled = true },
            quickfile = { enabled = true },
            scope = { enabled = true },
            statuscolumn = { enabled = true },
            words = { enabled = true },
        },
    },
    -- "HiPhish/rainbow-delimiters.nvim",
    --{
    --    "lukas-reineke/indent-blankline.nvim",
    --    main = "ibl",
    --    ---@module "ibl"
    --    ---@type ibl.config
    --    opts = {},
    --    config = function()
    --        require("ibl").setup()
    --    end,
    --},

    "romainl/vim-cool",
    "myusuf3/numbers.vim",
    {
        "nvim-lualine/lualine.nvim",
        dependenciess = {
            "nvim-tree/nvim-web-devicons",
            lazy = true,
        },
    },
    "nvim-tree/nvim-web-devicons",

    -- colours
    { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
}

require("lazy").setup(plugins, {})
