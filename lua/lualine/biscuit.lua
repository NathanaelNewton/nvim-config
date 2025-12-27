local colours = {
    -- Your theme's color palette
    black        = '#1a1515',
    white        = '#dcc9bc',
    red          = '#cf223e',
    green        = '#959a6b',
    blue         = '#614f76',
    yellow       = '#e39c45',
    gray         = '#725a5a',
    darkgray     = '#453636',
    lightgray    = '#9c8181',
    inactivegray = '#725a5a',
}

local biscuit = {
    normal = {
        a = { bg = colours.white, fg = colours.black, gui = 'bold' },
        b = { bg = colours.black, fg = colours.black },
        c = { bg = colours.gray, fg = colours.white },
        x = { bg = colours.gray, fg = colours.white },
        y = { bg = colours.black, fg = colours.black },
        z = { bg = colours.white, fg = colours.black, gui = 'bold' },
    },
    insert = {
        a = { bg = colours.blue, fg = colours.black, gui = 'bold' },
        z = { bg = colours.blue, fg = colours.black, gui = 'bold' },
    },
    visual = {
        a = { bg = colours.yellow, fg = colours.black, gui = 'bold' },
        z = { bg = colours.yellow, fg = colours.black, gui = 'bold' },
    },
    replace = {
        a = { bg = colours.red, fg = colours.black, gui = 'bold' },
        z = { bg = colours.red, fg = colours.black, gui = 'bold' },
    },
    command = {
        a = { bg = colours.gray, fg = colours.black, gui = 'bold' },
        z = { bg = colours.gray, fg = colours.black, gui = 'bold' },
    },
    inactive = {
        a = { bg = colours.darkgray, fg = colours.gray, gui = 'bold' },
        b = { bg = colours.darkgray, fg = colours.gray },
        c = { bg = colours.darkgray, fg = colours.gray },
        x = { bg = colours.darkgray, fg = colours.gray },
        y = { bg = colours.darkgray, fg = colours.gray },
        z = { bg = colours.darkgray, fg = colours.gray, gui = 'bold' },
    },
}

return biscuit
