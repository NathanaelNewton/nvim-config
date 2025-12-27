-- Buffer Navigation Plugin
-- Place this in ~/.config/nvim/lua/buffer_nav.lua

local M = {}

-- State variables
local popup_win = nil
local popup_buf = nil
local current_selection = 1
local buffer_list = {}
local buffer_access_times = {}

-- Track buffer access times for true MRU
local function track_buffer_access()
    local current_buf = vim.api.nvim_get_current_buf()
    buffer_access_times[current_buf] = vim.fn.reltimestr(vim.fn.reltime())
end

-- Get the last 10 buffers sorted by most recent access (excluding current buffer)
local function get_recent_buffers()
    local buffers = {}
    local current_buf = vim.api.nvim_get_current_buf()

    -- Get all listed buffers except the current one
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buflisted and buf ~= current_buf then
            local name = vim.api.nvim_buf_get_name(buf)
            if name ~= "" then
                local access_time = buffer_access_times[buf] or "0"
                table.insert(buffers, {
                    bufnr = buf,
                    name = vim.fn.fnamemodify(name, ':t'), -- Just filename
                    full_path = name,
                    access_time = tonumber(access_time)
                })
            end
        end
    end

    -- Sort by access time (most recent first)
    table.sort(buffers, function(a, b)
        return (a.access_time or 0) > (b.access_time or 0)
    end)

    -- Return only the first 10
    local result = {}
    for i = 1, math.min(10, #buffers) do
        table.insert(result, buffers[i])
    end

    return result
end

-- Close the popup
local function close_popup()
    if popup_win and vim.api.nvim_win_is_valid(popup_win) then
        -- Return to the original window before closing
        local orig_win = vim.fn.win_getid(vim.fn.winnr('#'))
        if orig_win and vim.api.nvim_win_is_valid(orig_win) then
            vim.api.nvim_set_current_win(orig_win)
        end
        vim.api.nvim_win_close(popup_win, true)
    end
    popup_win = nil
    popup_buf = nil
    current_selection = 1
end

-- Navigate to selected buffer
local function goto_buffer()
    if #buffer_list > 0 and current_selection <= #buffer_list then
        local selected_buf = buffer_list[current_selection]
        close_popup()
        vim.api.nvim_set_current_buf(selected_buf.bufnr)
    end
end

-- Update the popup content and highlight
local function update_popup()
    if not popup_win or not vim.api.nvim_win_is_valid(popup_win) then
        return
    end

    -- Clear existing highlights
    vim.api.nvim_buf_clear_namespace(popup_buf, -1, 0, -1)

    -- Update content
    local lines = {}
    for i, buf in ipairs(buffer_list) do
        local prefix = i == current_selection and "> " or "  "
        table.insert(lines, prefix .. buf.name)
    end

    vim.api.nvim_buf_set_option(popup_buf, 'modifiable', true)
    vim.api.nvim_buf_set_lines(popup_buf, 0, -1, false, lines)
    vim.api.nvim_buf_set_option(popup_buf, 'modifiable', false)

    -- Highlight current selection
    vim.api.nvim_buf_add_highlight(popup_buf, -1, 'Type', current_selection - 1, 0, -1)
end

-- Move selection down
local function move_down()
    if current_selection < #buffer_list then
        current_selection = current_selection + 1
        update_popup()
    end
end

-- Create the popup window
local function create_popup()
    buffer_list = get_recent_buffers()

    if #buffer_list == 0 then
        print("no buffers available")
        return
    end

    -- Create buffer for popup
    popup_buf = vim.api.nvim_create_buf(false, true)

    -- Prepare content
    local lines = {}
    for i, buf in ipairs(buffer_list) do
        local prefix = i == current_selection and "> " or "  "
        table.insert(lines, prefix .. buf.name)
    end

    -- Set buffer content
    vim.api.nvim_buf_set_lines(popup_buf, 0, -1, false, lines)

    -- Calculate popup dimensions
    local width = 50
    local height = #buffer_list
    local row = math.floor((vim.o.lines - height) / 2)
    local col = math.floor((vim.o.columns - width) / 2)

    -- Create popup window (note: second parameter is true to enter the window)
    popup_win = vim.api.nvim_open_win(popup_buf, true, {
        relative = 'editor',
        width = width,
        height = height,
        row = row,
        col = col,
        style = 'minimal',
        border = 'rounded',
        title = ' Take Ten ',
        title_pos = 'center'
    })

    -- Set window options
    vim.api.nvim_win_set_option(popup_win, 'winhl', 'Normal:Normal,FloatBorder:FloatBorder')

    -- Set buffer options
    vim.api.nvim_buf_set_option(popup_buf, 'modifiable', false)
    vim.api.nvim_buf_set_option(popup_buf, 'bufhidden', 'wipe')

    -- Highlight current selection
    vim.api.nvim_buf_add_highlight(popup_buf, -1, 'Type', current_selection - 1, 0, -1)

    -- Set up buffer-local keymaps for the popup
    local opts = { buffer = popup_buf, silent = true, nowait = true }
    vim.keymap.set('n', '<Tab>', move_down, opts)
    vim.keymap.set('n', '<Space>', goto_buffer, opts)
    vim.keymap.set('n', '<Esc>', close_popup, opts)
    vim.keymap.set('n', '<CR>', goto_buffer, opts) -- Enter key as alternative
    vim.keymap.set('n', 'q', close_popup, opts)    -- q to quit
end

-- Main function to show buffer navigator
function M.show_buffer_nav()
    if popup_win and vim.api.nvim_win_is_valid(popup_win) then
        -- If popup is already open, move down instead
        move_down()
    else
        -- Create new popup
        current_selection = 1
        create_popup()
    end
end

-- Handle space key press
function M.select_buffer()
    goto_buffer()
end

-- Handle escape key press
function M.close_nav()
    close_popup()
end

-- Setup function
function M.setup()
    -- Track buffer access for MRU ordering
    vim.api.nvim_create_autocmd({ 'BufEnter' }, {
        callback = track_buffer_access
    })

    -- Set up keymaps
    vim.keymap.set('n', '<BS>', M.show_buffer_nav, { desc = 'Show buffer navigator' })

    -- Auto-close popup when switching windows
    vim.api.nvim_create_autocmd({ 'WinLeave' }, {
        callback = function()
            if popup_win and vim.api.nvim_win_is_valid(popup_win) then
                -- Only close if we're leaving the popup window
                if vim.api.nvim_get_current_win() == popup_win then
                    vim.defer_fn(function()
                        if popup_win and vim.api.nvim_win_is_valid(popup_win) then
                            close_popup()
                        end
                    end, 10)
                end
            end
        end
    })
end

return M
