func repeatedStringMatch(a string, b string, x int, y int) bool {
    var n int64
    var m int64
    var u int64
    var v int64
    var length int64
    var count int64
    var i int64
    var j int64
    var t int64
    var f []int64
    n = int64(len(a))
    m = int64(len(b))
    u = n
    v = m
    for (v > 0) {
        t = (u % v)
        u = v
        v = t
    }
    length = min((m * int64(y)), ((n + m) - u))
    count = n
    if (length == ((n + m) - u)) {
        count = u
    }
    count = min(count, (((n * int64(x)) - (m * int64(y))) + 1))
    if (count <= 0) {
        return false
    }
    if (length == 0) {
        return true
    }
    f = make([]int64, length)
    for fill := range f { f[fill] = 0 }
    i = 1
    j = 0
    for (i < length) {
        for ((j > 0) && (int64(b[(i % m)]) != int64(b[(j % m)]))) {
            j = f[(j - 1)]
        }
        if (int64(b[(i % m)]) == int64(b[(j % m)])) {
            j = (j + 1)
        }
        f[i] = j
        i = (i + 1)
    }
    j = 0
    i = 0
    for (i < ((length + count) - 1)) {
        for ((j > 0) && (int64(a[(i % n)]) != int64(b[(j % m)]))) {
            j = f[(j - 1)]
        }
        if (int64(a[(i % n)]) == int64(b[(j % m)])) {
            j = (j + 1)
        }
        if (j == length) {
            return true
        }
        i = (i + 1)
    }
    return false
}
