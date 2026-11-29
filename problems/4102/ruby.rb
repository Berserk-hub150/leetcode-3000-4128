def count_valid_substrings(s)
    ans = 0
    last = 0
    i = 0
    ans = 0
    last = (-1)
    i = 0
    while (i < s.length)
        if ((i >= 2) && (s.getbyte((i - 2)) == 97) && (s.getbyte((i - 1)) == 98) && (s.getbyte(i) == 99))
            last = (i - 2)
        end
        ans = ((ans + i) - last)
        i = (i + 1)
    end
    return ans
end
