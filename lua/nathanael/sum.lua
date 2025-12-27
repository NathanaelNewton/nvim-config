 -- make the s key actually useful by using it for quick macros --

vim.keymap.set('n', 's', 
function()

    local uin = vim.fn.input("sum stuff: ")

    local num_mode = true
    local count_str = ''
    local macro = ''
    for i = 1, uin:len() do

        chr = uin[i]

        if chr == 's':
            num_mode = false
        end

        if num_mode then
            count_str += chr
            goto continue

        else
            macro += chr
        end

    end

    local count = tonumber(count_str)

    for i = 1, count do
        
        -- run macro
        
    end

end
)
