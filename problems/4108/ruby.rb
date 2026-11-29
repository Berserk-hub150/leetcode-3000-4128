def min_cost(n, colors, edges)
    i = 0
    endIndex = 0
    total = 0
    mn = 0
    u = 0
    v = 0
    e = 0
    head = []
    to = []
    nextEdge = []
    parent = []
    order = []
    size = []
    dp = []
    head = Array.new(n, (-1))
    to = Array.new((2 * edges.length), 0)
    nextEdge = Array.new((2 * edges.length), 0)
    i = 0
    while (i < edges.length)
        u = edges[i][0]
        v = edges[i][1]
        to[(2 * i)] = v
        nextEdge[(2 * i)] = head[u]
        head[u] = (2 * i)
        to[((2 * i) + 1)] = u
        nextEdge[((2 * i) + 1)] = head[v]
        head[v] = ((2 * i) + 1)
        i = (i + 1)
    end
    parent = Array.new(n, (-2))
    order = Array.new(n, 0)
    parent[0] = (-1)
    endIndex = 1
    i = 0
    while (i < endIndex)
        u = order[i]
        e = head[u]
        while (e >= 0)
            v = to[e]
            if (parent[v] == (-2))
                parent[v] = u
                order[endIndex] = v
                endIndex = (endIndex + 1)
            end
            e = nextEdge[e]
        end
        i = (i + 1)
    end
    size = Array.new(n, 1)
    dp = Array.new(n, 0)
    total = 0
    mn = 0
    i = (n - 1)
    while (i >= 0)
        u = order[i]
        e = head[u]
        while (e >= 0)
            v = to[e]
            if (parent[v] == u)
                size[u] = (size[u] + size[v])
                dp[u] = (dp[u] + [0, dp[v]].min)
            end
            e = nextEdge[e]
        end
        if (colors.getbyte(u) == 82)
            total = (total + size[u])
            dp[u] = (dp[u] - size[u])
        else
            dp[u] = (dp[u] + size[u])
        end
        mn = [mn, dp[u]].min
        i = (i - 1)
    end
    return (total + mn)
end
