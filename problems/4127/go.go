func maxRevenue(positions []int, revenue []int, gap int, boost int64) int64 {
    var n int64
    var i int64
    var width int64
    var ans int64
    var base int64
    var lo int64
    var hi int64
    var left int64
    var mid int64
    var endIndex int64
    var j int64
    var k int64
    var x []int64
    var a []int64
    var sx []int64
    var sa []int64
    var pre []int64
    var suf []int64
    n = int64(len(positions))
    x = make([]int64, n)
    for fill := range x { x[fill] = 0 }
    a = make([]int64, n)
    for fill := range a { a[fill] = 0 }
    i = 0
    for (i < n) {
        x[i] = int64(positions[i])
        a[i] = int64(revenue[i])
        i = (i + 1)
    }
    sx = make([]int64, n)
    for fill := range sx { sx[fill] = 0 }
    sa = make([]int64, n)
    for fill := range sa { sa[fill] = 0 }
    width = 1
    for (width < n) {
        base = 0
        for (base < n) {
            mid = min(n, (base + width))
            endIndex = min(n, (base + (2 * width)))
            i = base
            j = mid
            k = base
            for (k < endIndex) {
                if ((j >= endIndex) || ((i < mid) && (x[i] <= x[j]))) {
                    sx[k] = x[i]
                    sa[k] = a[i]
                    i = (i + 1)
                } else {
                    sx[k] = x[j]
                    sa[k] = a[j]
                    j = (j + 1)
                }
                k = (k + 1)
            }
            base = (base + (2 * width))
        }
        i = 0
        for (i < n) {
            x[i] = sx[i]
            a[i] = sa[i]
            i = (i + 1)
        }
        width = (width * 2)
    }
    pre = make([]int64, (n + 1))
    for fill := range pre { pre[fill] = 0 }
    suf = make([]int64, (n + 1))
    for fill := range suf { suf[fill] = 0 }
    i = 0
    for (i < n) {
        lo = 0
        hi = i
        for (lo < hi) {
            mid = ((lo + hi) / 2)
            if (x[mid] <= (x[i] - int64(gap))) {
                lo = (mid + 1)
            } else {
                hi = mid
            }
        }
        pre[(i + 1)] = max(pre[i], (a[i] + pre[lo]))
        i = (i + 1)
    }
    i = (n - 1)
    for (i >= 0) {
        lo = (i + 1)
        hi = n
        for (lo < hi) {
            mid = ((lo + hi) / 2)
            if (x[mid] < (x[i] + int64(gap))) {
                lo = (mid + 1)
            } else {
                hi = mid
            }
        }
        suf[i] = max(suf[(i + 1)], (a[i] + suf[lo]))
        i = (i - 1)
    }
    ans = pre[n]
    i = 0
    for (i < n) {
        lo = 0
        hi = i
        for (lo < hi) {
            mid = ((lo + hi) / 2)
            if (x[mid] <= (x[i] - (2 * int64(gap)))) {
                lo = (mid + 1)
            } else {
                hi = mid
            }
        }
        left = lo
        lo = (i + 1)
        hi = n
        for (lo < hi) {
            mid = ((lo + hi) / 2)
            if (x[mid] < (x[i] + (2 * int64(gap)))) {
                lo = (mid + 1)
            } else {
                hi = mid
            }
        }
        ans = max(ans, ((pre[left] + (a[i] * boost)) + suf[lo]))
        i = (i + 1)
    }
    return ans
}
