-- Function to create a vertically split floating window
local function create_split_floating_window()
    local win_height = 15

    -- starting position
    local row = 3
    local col = 10

    -- create two buffers for the split
    local buf1 = vim.api.nvim_create_buf(false, true) -- no file, scratch buffer
    local buf2 = vim.api.nvim_create_buf(false, true)

    -- get filerift re_in folders
    local re_in_dirs = {}
    local content = io.open("/home/nathanael/.config/filerift/config.py", "r"):read("*all")
    local path = ""
    for line in content:gmatch("[^\r\n]+") do
        local working_dir = line:match('^working_dir%s*=%s*"(.-)"$')
        if working_dir then
            path = working_dir .. "/re_in"
            break
        end
    end
    local dirs = vim.fn.readdir(path, function(name)
        return vim.fn.isdirectory(path .. "/" .. name) == 1
    end)
    for _, dirname in ipairs(dirs) do
        re_in_dirs[#re_in_dirs + 1] = dirname
    end

    -- set buffer content
    vim.api.nvim_buf_set_lines(buf1, 0, -1, false, re_in_dirs)
    vim.api.nvim_buf_set_lines(buf2, 0, -1, false, { " r: recode", " f: force" })

    -- border configuration
    local border = "none" -- Options: "none", "single", "double", "rounded", "solid", "shadow"

    -- create left floating window
    vim.api.nvim_set_hl(0, "RiftToolBG", { link = "CursorLine" })
    local win1 = vim.api.nvim_open_win(buf1, true, {
        relative = "editor",
        width = 20,
        height = win_height,
        row = row,
        col = col,
        style = "minimal",
        border = border,
    })
    -- vim.wo[win1].winhighlight = "Normal:RiftToolBG"

    -- create right floating window
    local win2 = vim.api.nvim_open_win(buf2, false, {
        relative = "editor",
        width = 11,
        height = win_height,
        row = row,
        col = col + 20,
        style = "minimal",
        border = border,
    })

    -- set window options
    vim.api.nvim_win_set_option(win1, "winhl", "Normal:RiftToolBG")
    vim.api.nvim_win_set_option(win2, "winhl", "Normal:Comment")
    vim.api.nvim_win_set_option(win1, "readonly", true)

    -- keymaps to navigate between splits
    local opts = { noremap = true, silent = true, buffer = buf1 }
    vim.keymap.set("n", "q", function()
        vim.api.nvim_win_close(win1, true)
        vim.api.nvim_win_close(win2, true)
    end, opts)
    vim.keymap.set("n", "<Esc>", function()
        vim.api.nvim_win_close(win1, true)
        vim.api.nvim_win_close(win2, true)
    end, opts)
    vim.keymap.set("n", "r", function()
        local line_number = vim.fn.line(".")
        local command = "rift -r " .. re_in_dirs[line_number] .. " --no-colour"
        local output = vim.fn.system(command)
        print(command .. "\n" .. output)
    end, opts)
    vim.keymap.set("n", "f", function()
        local line_number = vim.fn.line(".")
        local command = "rift -f " .. re_in_dirs[line_number] .. " --no-colour"
        local output = vim.fn.system(command)
        print(command .. "\n" .. output)
    end, opts)

    -- focus on left window
    vim.api.nvim_set_current_win(win1)
end

-- create a command to open the split floating window
vim.api.nvim_create_user_command("SplitFloat", create_split_floating_window, {})

-- optional: Create a keymap to trigger it
vim.keymap.set(
    "n",
    "<leader>rq",
    create_split_floating_window,
    { noremap = true, silent = true, desc = "Open split floating window" }
)
