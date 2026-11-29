func rangeWeightedSum(nums []int, queries [][]int) []int64 {
    var n int64
    var i int64
    var count int64
    var q int64
    var j int64
    var d int64
    var wd int64
    var op int64
    var l int64
    var r int64
    var p int64
    var total int64
    var a []int64
    var s []int64
    var w []int64
    var out []int64
    n = int64(len(nums))
    a = make([]int64, n)
    for fill := range a { a[fill] = 0 }
    s = make([]int64, (n + 1))
    for fill := range s { s[fill] = 0 }
    w = make([]int64, (n + 1))
    for fill := range w { w[fill] = 0 }
    i = 0
    for (i < n) {
        a[i] = int64(nums[i])
        j = (i + 1)
        d = a[i]
        wd = (j * d)
        for (j <= n) {
            s[j] = (s[j] + d)
            w[j] = (w[j] + wd)
            j = (j + (j & (-j)))
        }
        i = (i + 1)
    }
    out = make([]int64, int64(len(queries)))
    for fill := range out { out[fill] = 0 }
    count = 0
    q = 0
    for (q < int64(len(queries))) {
        op = int64(queries[q][0])
        l = int64(queries[q][1])
        r = int64(queries[q][2])
        if (op == 1) {
            d = (r - a[l])
            a[l] = r
            j = (l + 1)
            wd = (j * d)
            for (j <= n) {
                s[j] = (s[j] + d)
                w[j] = (w[j] + wd)
                j = (j + (j & (-j)))
            }
        } else {
            p = 0
            total = 0
            j = (r + 1)
            for (j > 0) {
                p = (p + s[j])
                total = (total + w[j])
                j = (j - (j & (-j)))
            }
            j = l
            for (j > 0) {
                p = (p - s[j])
                total = (total - w[j])
                j = (j - (j & (-j)))
            }
            out[count] = (total - (l * p))
            count = (count + 1)
        }
        q = (q + 1)
    }
    return out[:count]
}
