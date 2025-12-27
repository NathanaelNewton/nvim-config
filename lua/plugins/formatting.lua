return {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
        local conform = require("conform")

        conform.setup({
            formatters_by_ft = {
                lua = { "stylua" },
                python = { "black" },
            },
            formatters = {
                stylua = {
                    prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
                },
                -- black = {
                -- 	prepend_args = { "--line-length", "88" },
                -- },
            },
            format_on_save = {
                lsp_fallback = true,
                async = false,
                timeout_ms = 3000,
            },
        })
        vim.keymap.set("n", "<leader>gf", function()
            conform.format({
                lsp_fallback = true,
                async = false,
                timeout_ms = 3000,
            })
        end)
    end,
}
