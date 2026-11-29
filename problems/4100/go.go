func minActivationCost(edges [][]int, values []int) int {
    var n int64
    var i int64
    var ans int64
    var x int64
    var b int64
    var u int64
    var v int64
    var w int64
    var p []int64
    var best []int64
    n = int64(len(values))
    p = make([]int64, n)
    for fill := range p { p[fill] = 0 }
    best = make([]int64, n)
    for fill := range best { best[fill] = 9000000000000000 }
    i = 0
    for (i < n) {
        x = int64(values[i])
        b = 0
        for (x > 0) {
            x = (x & (x - 1))
            b = (1 - b)
        }
        p[i] = b
        i = (i + 1)
    }
    ans = 9000000000000000
    i = 0
    for (i < int64(len(edges))) {
        u = int64(edges[i][0])
        v = int64(edges[i][1])
        w = int64(edges[i][2])
        if (p[u] == p[v]) {
            ans = min(ans, w)
        } else {
            if (p[u] > p[v]) {
                u = v
            }
            ans = min(ans, (best[u] + w))
            best[u] = min(best[u], w)
        }
        i = (i + 1)
    }
    if (ans == 9000000000000000) {
        return int((-1))
    }
    return int(ans)
}
