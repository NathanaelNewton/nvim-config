return {
    {
        "folke/neodev.nvim",
        opts = {},
        config = function()
            require("neodev").setup({})
        end,
    },
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = { "hrsh7th/cmp-nvim-lsp" },
        opts = { inlay_hints = true },
        config = function()
            local cmp_nvim_lsp = require("cmp_nvim_lsp")
            local keymap = vim.keymap

            local opts = { noremap = true, silent = true }

            local on_attach = function(_, bufnr)
                opts.buffer = bufnr

                opts.desc = "Show LSP references"
                keymap.set("n", "gR", "<cmd>Telescope lsp_references<CR>", opts)

                opts.desc = "Go to declaration"
                keymap.set("n", "gD", vim.lsp.buf.declaration, opts)

                opts.desc = "Show LSP definitions"
                keymap.set("n", "gd", "<cmd>Telescope lsp_definitions<CR>", opts)

                opts.desc = "Show LSP implementations"
                keymap.set("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts)

                opts.desc = "Show LSP type definitions"
                keymap.set("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", opts)

                opts.desc = "See available code actions"
                keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)

                opts.desc = "Smart rename"
                keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

                opts.desc = "Show buffer diagnostics"
                keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts)

                opts.desc = "Show line diagnostics"
                keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)

                opts.desc = "Go to previous diagnostic"
                keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)

                opts.desc = "Go to next diagnostic"
                keymap.set("n", "]d", vim.diagnostic.goto_next, opts)

                opts.desc = "Show documentation for what is under cursor"
                keymap.set("n", "K", vim.lsp.buf.hover, opts)

                opts.desc = "Stop LSP"
                keymap.set("n", "<leader>ols", ":LspStop<CR>", opts)

                opts.desc = "Restart LSP"
                keymap.set("n", "<leader>olr", ":LspRestart<CR>", opts)

                opts.desc = "Get LSP Info"
                keymap.set("n", "<leader>oli", ":LspInfo<CR>", opts)
            end

            local capabilities = cmp_nvim_lsp.default_capabilities()

            -- Configure diagnostic display
            vim.diagnostic.config({
                virtual_text = true,
                signs = true,
                underline = true,
                update_in_insert = false,
                inlay_hints = true,
            })

            -- Define custom filerift_ls server using vim.lsp.config
            vim.lsp.config("filerift_ls", {
                cmd = { "python3", "/home/nathanael/Swordigo/file-rift-ls/server.py" },
                filetypes = { "filerift" },
                root_markers = { ".git" },
                name = "filerift-ls",
                capabilities = capabilities,
                on_attach = on_attach,
            })

            -- Configure built-in servers
            vim.lsp.config("pyright", {
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {
                    python = {
                        pythonPath = vim.fn.exepath("python3"),
                        analysis = {
                            autoSearchPaths = true,
                            useLibraryCodeForTypes = true,
                            diagnosticMode = "workspace",
                            typeCheckingMode = "basic",
                        },
                    },
                },
                offset_encoding = "utf-16",
            })

            vim.lsp.config("lua_ls", {
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" },
                        },
                        completion = {
                            callSnippet = "Disable",
                        },
                        hint = {
                            enable = true,
                        },
                    },
                },
                offset_encoding = "utf-8",
            })

            vim.lsp.config("clangd", {
                capabilities = capabilities,
                on_attach = on_attach,
            })

            vim.lsp.config("clojure_lsp", {
                capabilities = capabilities,
                on_attach = on_attach,
            })

            vim.lsp.config("biome", {
                capabilities = capabilities,
                on_attach = on_attach,
            })

            vim.lsp.config("cssls", {
                capabilities = capabilities,
                on_attach = on_attach,
            })

            vim.lsp.config("buf", {
                capabilities = capabilities,
                on_attach = on_attach,
                cmd = { "buf", "lsp", "serve" },
                filetypes = { "proto" },
            })

            -- Enable servers
            vim.lsp.enable("filerift_ls")
            vim.lsp.enable("pyright")
            vim.lsp.enable("lua_ls")
            vim.lsp.enable("clangd")
            vim.lsp.enable("clojure_lsp")
            vim.lsp.enable("biome")
            vim.lsp.enable("buf")
        end,
    },
    "hrsh7th/cmp-nvim-lsp-signature-help",
}
