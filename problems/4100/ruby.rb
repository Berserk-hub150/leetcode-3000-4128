def min_activation_cost(edges, values)
    n = 0
    i = 0
    ans = 0
    x = 0
    b = 0
    u = 0
    v = 0
    w = 0
    p = []
    best = []
    n = values.length
    p = Array.new(n, 0)
    best = Array.new(n, 9000000000000000)
    i = 0
    while (i < n)
        x = values[i]
        b = 0
        while (x > 0)
            x = (x & (x - 1))
            b = (1 - b)
        end
        p[i] = b
        i = (i + 1)
    end
    ans = 9000000000000000
    i = 0
    while (i < edges.length)
        u = edges[i][0]
        v = edges[i][1]
        w = edges[i][2]
        if (p[u] == p[v])
            ans = [ans, w].min
        else
            if (p[u] > p[v])
                u = v
            end
            ans = [ans, (best[u] + w)].min
            best[u] = [best[u], w].min
        end
        i = (i + 1)
    end
    if (ans == 9000000000000000)
        return (-1)
    end
    return ans
end
