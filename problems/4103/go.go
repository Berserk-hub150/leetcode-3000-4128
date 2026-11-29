func canRemoveAll(types []int, colors []int, groupSize []int) bool {
    var n int64
    var top int64
    var i int64
    var t int64
    var c int64
    var st []int64
    var sc []int64
    var counts []int64
    n = int64(len(types))
    st = make([]int64, n)
    for fill := range st { st[fill] = 0 }
    sc = make([]int64, n)
    for fill := range sc { sc[fill] = 0 }
    counts = make([]int64, n)
    for fill := range counts { counts[fill] = 0 }
    top = 0
    i = 0
    for (i < n) {
        t = int64(types[i])
        c = int64(colors[i])
        if ((top == 0) || (st[(top - 1)] != t) || (sc[(top - 1)] != c)) {
            st[top] = t
            sc[top] = c
            counts[top] = 0
            top = (top + 1)
        }
        counts[(top - 1)] = (counts[(top - 1)] + 1)
        if (counts[(top - 1)] == int64(groupSize[t])) {
            top = (top - 1)
        }
        i = (i + 1)
    }
    return (top == 0)
}
