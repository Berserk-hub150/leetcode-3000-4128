def count_valid_substrings(s)
    a = 0
    b = 0
    c = 0
    ans = 0
    i = 0
    x = 0
    a = (-1)
    b = (-1)
    c = (-1)
    ans = 0
    i = 0
    while (i < s.length)
        x = s.getbyte(i)
        if (x == 97)
            a = i
        else
            if (x == 98)
                b = a
            else
                if (x == 99)
                    c = b
                end
            end
        end
        ans = ((ans + i) - c)
        i = (i + 1)
    end
    return ans
end
