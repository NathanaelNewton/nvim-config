vim.g.mapleader = " "

-- nav
vim.keymap.set("n", "<leader><leader>", ":HopWord<Cr>")
vim.keymap.set("n", "<C-h>", "8<C-e>8j")
vim.keymap.set("n", "<C-l>", "8<C-y>8k")
vim.keymap.set({ "n", "v" }, "(", "k{j_")
vim.keymap.set({ "n", "v" }, ")", "j}k_")

vim.keymap.set("n", "z;", "za")

vim.keymap.set("n", "<C-J>", ":put =repeat(nr2char(10), v:count1)<CR>")
vim.keymap.set("n", "<C-K>", ":put! =repeat(nr2char(10), v:count1)<CR>")

vim.keymap.set("n", "n", "'Nn'[v:searchforward]", { expr = true })
vim.keymap.set("n", "N", "'nN'[v:searchforward]", { expr = true })

vim.keymap.set("n", "Sj", ":Treewalker Down<CR>")
vim.keymap.set("n", "Sk", ":Treewalker Up<CR>")
vim.keymap.set("n", "Sh", ":Treewalker Left<CR>")
vim.keymap.set("n", "Sl", ":Treewalker Right<CR>")

vim.keymap.set("n", "SSj", ":Treewalker SwapDown<CR>")
vim.keymap.set("n", "SSk", ":Treewalker SwapUp<CR>")
vim.keymap.set("n", "SSh", ":Treewalker SwapLeft<CR>")
vim.keymap.set("n", "SSl", ":Treewalker SwapRight<CR>")

-- sys
vim.keymap.set("n", "<leader>e", vim.cmd.Oil)
vim.keymap.set("n", "-", vim.cmd.Oil)
vim.keymap.set("n", "<leader>s", vim.cmd.w)
vim.keymap.set("n", "<leader>q", "@@")

-- util
vim.keymap.set("n", "<leader>cs", ":Cheat<Cr>")

-- buffers
vim.keymap.set("n", "<leader>l", "<C-6>")
vim.keymap.set("n", "<leader>bb", vim.cmd.buffers)
vim.keymap.set("n", "<leader>bp", vim.cmd.bprevious)
vim.keymap.set("n", "<leader>bn", vim.cmd.bnext)

vim.keymap.set("n", "<leader>bh", "ggVG:.!python3 /home/nathanael/Scripts/nvhex.py -p % -w 32 -c 2<Cr>")

-- undotree
vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle)
vim.keymap.set("n", "<leader>i", vim.cmd.UndotreeFocus)

-- terminal
vim.keymap.set("n", "<leader>;", ':ToggleTerm direction="float"<Cr>')
vim.keymap.set("n", "<leader>:", ':ToggleTerm size=50 direction="vertical"<Cr>')
vim.keymap.set("n", "<leader>'", ":!")

vim.keymap.set("n", "<leader>rp", ":!python3 <C-r>%<Cr>")
vim.keymap.set("n", "<leader>rl", ":!lua <C-r>%<Cr>")
vim.keymap.set("n", "<leader>rj", ":!bb <C-r>%<Cr>")

vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]])

-- filerift
vim.keymap.set("n", "<leader>r", ":<Cr>")
vim.keymap.set("n", "<leader>rr", ":!rift -n --recode<Cr>")
vim.keymap.set("n", "<leader>rd", ":!rift -n --decode<Cr>")
vim.keymap.set("n", "<leader>ru", ":!rift -n --user<Cr>")
vim.keymap.set("n", "<leader>rb", ":!riftdev -n --build<Cr>")
vim.keymap.set("n", "<leader>rf", ":!rift -n --force<Cr>")
vim.keymap.set("n", "<leader>rh", ":!rift -n --path %<Cr>")

vim.keymap.set("n", "<leader>ri", function()
    local row, _ = vim.api.nvim_win_get_cursor(0)
    local line_num = tostring(row[1])
    local file_name = vim.fn.getreg("%")
    vim.api.nvim_feedkeys(":!rift -n --info " .. file_name .. ":" .. line_num .. "\n", "", false)
end, { silent = true })
vim.keymap.set("n", "<leader>rt", "m'$F$lyiwk<C-o>:!rift -n --info .<C-r>0<Cr>", { silent = true })

vim.keymap.set("n", "cic", "?\\$<Cr>jc/\\$end<Cr>", { silent = true }) -- change in chunk (fr lua chunk)
vim.keymap.set("n", "dic", "?\\$<Cr>jd/\\$end<Cr>", { silent = true }) -- delete in chunk (fr lua chunk)
vim.keymap.set("n", "yic", "?\\$<Cr>jy/\\$end<Cr>", { silent = true }) -- yank in chunk (fr lua chunk)
vim.keymap.set("n", "Yic", '?\\$<Cr>j"+y/\\$end<Cr>', { silent = true }) -- yank in chunk to system clipboard(fr lua chunk)
vim.keymap.set("n", ">ic", "?\\$<Cr>j>/\\$end<Cr>", { silent = true }) -- indent in chunk (fr lua chunk)
vim.keymap.set("n", "<ic", "?\\$<Cr>j</\\$end<Cr>", { silent = true }) -- dedent in chunk (fr lua chunk)

-- disp
vim.keymap.set("n", "<leader>n", vim.cmd.NumbersToggle)
vim.keymap.set("n", "<leader>N", vim.cmd.NumbersOnOff)
vim.keymap.set("n", "<leader>osb", ":set scrolloff=9999<Cr>jk", { silent = true })
vim.keymap.set("n", "<leader>oss", ":set scrolloff=5<Cr>", { silent = true })
vim.keymap.set("n", "<leader>ow", function()
    vim.wo.wrap = not vim.wo.wrap
end)

-- formatting and linting
-- leader gf = conform.format

-- splits
vim.keymap.set("n", "<leader>cc", ":split<Cr>w", { silent = true })
vim.keymap.set("n", "<leader>cv", ":vsplit<Cr>w", { silent = true })
vim.keymap.set("n", "<leader>cx", ":close<Cr>", { silent = true })

vim.keymap.set("n", "<leader>cl", "10<C-W>-")
vim.keymap.set("n", "<leader>ch", "10<C-W>+")
vim.keymap.set("n", "<leader>ct", "15<C-W><")
vim.keymap.set("n", "<leader>cw", "15<C-W>>")

--tabs
vim.keymap.set("n", "<PageUp>", ":tabp<Cr>")
vim.keymap.set("n", "<PageDown>", ":tabn<Cr>")
vim.keymap.set("n", "<Find>", ":tabp<Cr>")
vim.keymap.set("n", "<Select>", ":tabn<Cr>")

-- q w e r t y u i o p
-- ^ ^ ^ ^ ^   ^ ^ ^
-- a s d f g h j k l ;
--   ^   ^   ^     ^ ^
-- z x c v b n m , . /
--     ^     ^
