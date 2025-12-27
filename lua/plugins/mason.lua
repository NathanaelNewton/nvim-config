return {
    {
        "williamboman/mason.nvim",
        dependencies = {
            "williamboman/mason-lspconfig"
        },
        config = function()
            local mason = require "mason"
            local mason_lspconfig = require "mason-lspconfig"
            mason.setup()
            mason_lspconfig.setup({
                ensure_installed = {
                    "pyright",
                    "lua_ls",
                    "clojure_lsp",
                    "biome"
                },
                automatic_installation = true,
                automatic_enable = false,
            })
        end,
    },
}
