def count_valid_strings(n, k)
    modulus = 0
    first = 0
    ans = 0
    side = 0
    a = 0
    exp = 0
    modulus = 1000000007
    first = [n, k].min
    ans = 1
    side = 0
    while (side < 2)
        a = 26
        exp = first
        if (side == 1)
            a = 25
            exp = (n - first)
        end
        while (exp > 0)
            if ((exp % 2) == 1)
                ans = ((ans * a) % modulus)
            end
            a = ((a * a) % modulus)
            exp = (exp / 2)
        end
        side = (side + 1)
    end
    return ans
end
