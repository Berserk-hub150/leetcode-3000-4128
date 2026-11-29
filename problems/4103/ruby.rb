def can_remove_all(types, colors, groupSize)
    n = 0
    top = 0
    i = 0
    t = 0
    c = 0
    st = []
    sc = []
    counts = []
    n = types.length
    st = Array.new(n, 0)
    sc = Array.new(n, 0)
    counts = Array.new(n, 0)
    top = 0
    i = 0
    while (i < n)
        t = types[i]
        c = colors[i]
        if ((top == 0) || (st[(top - 1)] != t) || (sc[(top - 1)] != c))
            st[top] = t
            sc[top] = c
            counts[top] = 0
            top = (top + 1)
        end
        counts[(top - 1)] = (counts[(top - 1)] + 1)
        if (counts[(top - 1)] == groupSize[t])
            top = (top - 1)
        end
        i = (i + 1)
    end
    return (top == 0)
end
