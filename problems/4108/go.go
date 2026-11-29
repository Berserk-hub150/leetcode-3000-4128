func minCost(n int, colors string, edges [][]int) int64 {
    var i int64
    var endIndex int64
    var total int64
    var mn int64
    var u int64
    var v int64
    var e int64
    var head []int64
    var to []int64
    var nextEdge []int64
    var parent []int64
    var order []int64
    var size []int64
    var dp []int64
    head = make([]int64, int64(n))
    for fill := range head { head[fill] = (-1) }
    to = make([]int64, (2 * int64(len(edges))))
    for fill := range to { to[fill] = 0 }
    nextEdge = make([]int64, (2 * int64(len(edges))))
    for fill := range nextEdge { nextEdge[fill] = 0 }
    i = 0
    for (i < int64(len(edges))) {
        u = int64(edges[i][0])
        v = int64(edges[i][1])
        to[(2 * i)] = v
        nextEdge[(2 * i)] = head[u]
        head[u] = (2 * i)
        to[((2 * i) + 1)] = u
        nextEdge[((2 * i) + 1)] = head[v]
        head[v] = ((2 * i) + 1)
        i = (i + 1)
    }
    parent = make([]int64, int64(n))
    for fill := range parent { parent[fill] = (-2) }
    order = make([]int64, int64(n))
    for fill := range order { order[fill] = 0 }
    parent[0] = (-1)
    endIndex = 1
    i = 0
    for (i < endIndex) {
        u = order[i]
        e = head[u]
        for (e >= 0) {
            v = to[e]
            if (parent[v] == (-2)) {
                parent[v] = u
                order[endIndex] = v
                endIndex = (endIndex + 1)
            }
            e = nextEdge[e]
        }
        i = (i + 1)
    }
    size = make([]int64, int64(n))
    for fill := range size { size[fill] = 1 }
    dp = make([]int64, int64(n))
    for fill := range dp { dp[fill] = 0 }
    total = 0
    mn = 0
    i = (int64(n) - 1)
    for (i >= 0) {
        u = order[i]
        e = head[u]
        for (e >= 0) {
            v = to[e]
            if (parent[v] == u) {
                size[u] = (size[u] + size[v])
                dp[u] = (dp[u] + min(0, dp[v]))
            }
            e = nextEdge[e]
        }
        if (int64(colors[u]) == 82) {
            total = (total + size[u])
            dp[u] = (dp[u] - size[u])
        } else {
            dp[u] = (dp[u] + size[u])
        }
        mn = min(mn, dp[u])
        i = (i - 1)
    }
    return (total + mn)
}
