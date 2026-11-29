func earliestActivationTimes(n int, edges [][]int, requiredSignals []int) []int64 {
    var m int64
    var i int64
    var top int64
    var u int64
    var t int64
    var e int64
    var time int64
    var v int64
    var pos int64
    var last int64
    var lastv int64
    var par int64
    var child int64
    var head []int64
    var nextEdge []int64
    var need []int64
    var out []int64
    var ht []int64
    var hv []int64
    m = int64(len(edges))
    head = make([]int64, int64(n))
    for fill := range head { head[fill] = (-1) }
    nextEdge = make([]int64, m)
    for fill := range nextEdge { nextEdge[fill] = 0 }
    i = 0
    for (i < m) {
        u = int64(edges[i][0])
        nextEdge[i] = head[u]
        head[u] = i
        i = (i + 1)
    }
    need = make([]int64, int64(n))
    for fill := range need { need[fill] = 0 }
    i = 0
    for (i < int64(n)) {
        need[i] = int64(requiredSignals[i])
        i = (i + 1)
    }
    out = make([]int64, int64(n))
    for fill := range out { out[fill] = (-1) }
    out[0] = 0
    ht = make([]int64, (m + 1))
    for fill := range ht { ht[fill] = 0 }
    hv = make([]int64, (m + 1))
    for fill := range hv { hv[fill] = 0 }
    top = 0
    u = 0
    t = 0
    for (u >= 0) {
        e = head[u]
        for (e >= 0) {
            time = (t + int64(edges[e][2]))
            v = int64(edges[e][1])
            pos = top
            top = (top + 1)
            for (pos > 0) {
                par = ((pos - 1) / 2)
                if (ht[par] <= time) {
                    break
                }
                ht[pos] = ht[par]
                hv[pos] = hv[par]
                pos = par
            }
            ht[pos] = time
            hv[pos] = v
            e = nextEdge[e]
        }
        u = (-1)
        for (top > 0) {
            time = ht[0]
            v = hv[0]
            top = (top - 1)
            last = ht[top]
            lastv = hv[top]
            pos = 0
            for (((2 * pos) + 1) < top) {
                child = ((2 * pos) + 1)
                if (((child + 1) < top) && (ht[(child + 1)] < ht[child])) {
                    child = (child + 1)
                }
                if (ht[child] >= last) {
                    break
                }
                ht[pos] = ht[child]
                hv[pos] = hv[child]
                pos = child
            }
            ht[pos] = last
            hv[pos] = lastv
            if (out[v] == (-1)) {
                need[v] = (need[v] - 1)
                if (need[v] == 0) {
                    out[v] = time
                    t = time
                    u = v
                    break
                }
            }
        }
    }
    return out[:int64(n)]
}
