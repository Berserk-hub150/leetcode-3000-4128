def repeated_string_match(a, b, x, y)
    n = 0
    m = 0
    u = 0
    v = 0
    length = 0
    count = 0
    i = 0
    j = 0
    t = 0
    f = []
    n = a.length
    m = b.length
    u = n
    v = m
    while (v > 0)
        t = (u % v)
        u = v
        v = t
    end
    length = [(m * y), ((n + m) - u)].min
    count = n
    if (length == ((n + m) - u))
        count = u
    end
    count = [count, (((n * x) - (m * y)) + 1)].min
    if (count <= 0)
        return false
    end
    if (length == 0)
        return true
    end
    f = Array.new(length, 0)
    i = 1
    j = 0
    while (i < length)
        while ((j > 0) && (b.getbyte((i % m)) != b.getbyte((j % m))))
            j = f[(j - 1)]
        end
        if (b.getbyte((i % m)) == b.getbyte((j % m)))
            j = (j + 1)
        end
        f[i] = j
        i = (i + 1)
    end
    j = 0
    i = 0
    while (i < ((length + count) - 1))
        while ((j > 0) && (a.getbyte((i % n)) != b.getbyte((j % m))))
            j = f[(j - 1)]
        end
        if (a.getbyte((i % n)) == b.getbyte((j % m)))
            j = (j + 1)
        end
        if (j == length)
            return true
        end
        i = (i + 1)
    end
    return false
end
