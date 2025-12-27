require("nathanael")
require("nathanael.remap")
require("config.lazy")

local opts = vim.o

vim.cmd("set termguicolors")
vim.cmd("colorscheme smoke")
vim.cmd("colorscheme biscuit-nathanael")

-- disable kitty keyboard protocol to fix double input issue
vim.g.kitty_keyboard_protocol = false

-- Try disabling the specific capability
vim.opt.ttimeoutlen = 0

-- Or try this approach
-- vim.cmd([[
--   set nottyfast
-- ]])

-- Or disable specific terminal features
-- vim.opt.ttyfast = false

opts.swapfile = false

opts.number = true
opts.relativenumber = true

opts.foldmethod = "expr"
opts.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opts.foldlevel = 99
opts.foldlevelstart = 99

opts.tabstop = 4
opts.expandtab = true
opts.softtabstop = 4
opts.shiftwidth = 4
opts.autoindent = true

opts.wrap = false
opts.linebreak = true
opts.breakindent = true
opts.showbreak = "↪ "

opts.ignorecase = true
opts.smartcase = true

opts.signcolumn = "yes"

opts.splitright = true
opts.splitbelow = true

opts.cursorline = true

opts.scrolloff = 5
opts.sidescrolloff = 5

opts.formatoptions = "jql"

vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        vim.opt.formatoptions = "jql"
    end,
})

local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
parser_config.filerift = {
    install_info = {
        url = "/home/nathanael/Swordigo/tree-sitter-filerift",
        files = { "src/parser.c" },
        generate_requires_npm = false, -- if stand-alone parser without npm dependencies
        requires_generate_from_grammar = false, -- if folder contains pre-generated src/parser.c
    },
}

vim.filetype.add({
    extension = {
        fr = "filerift",
        fnt = "filerift",
        gdata = "filerift",
        gstate = "filerift",
        scl = "filerift",
        scene = "filerift",
        atlas = "filerift",
        sounds = "filerift",
        gopt = "filerift",
        scmap = "filerift",
        frproject = "filerift",
    },
})

local take_ten = require("nathanael.take_ten")
take_ten.setup()
vim.api.nvim_set_hl(0, "BufferNavSelected", { bg = "#3c3836", fg = "#fbf1c7", bold = true })

vim.lsp.handlers["window/showMessage"] = function(_, result, _)
    if result.type > 2 then -- Only show errors and warnings, not info
        vim.notify(result.message, vim.log.levels.INFO)
    end
end
