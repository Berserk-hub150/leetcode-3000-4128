func minOperations(nums []int) int {
    var n int64
    var side int64
    var ans int64
    var i int64
    var top int64
    var cost int64
    var j int64
    var v int64
    var x int64
    var t int64
    var last int64
    var pos int64
    var child int64
    var par int64
    var lc []int64
    var lh []int64
    var rc []int64
    var rh []int64
    var heap []int64
    n = int64(len(nums))
    if (n < 3) {
        return int((-1))
    }
    lc = make([]int64, n)
    for fill := range lc { lc[fill] = 0 }
    lh = make([]int64, n)
    for fill := range lh { lh[fill] = 0 }
    rc = make([]int64, n)
    for fill := range rc { rc[fill] = 0 }
    rh = make([]int64, n)
    for fill := range rh { rh[fill] = 0 }
    heap = make([]int64, ((2 * n) + 2))
    for fill := range heap { heap[fill] = 0 }
    side = 0
    for (side < 2) {
        top = 0
        cost = 0
        i = 0
        for (i < n) {
            j = i
            if (side == 1) {
                j = ((n - 1) - i)
            }
            v = (int64(nums[j]) - i)
            x = max(1, v)
            cost = ((cost + x) - v)
            t = 0
            for (t < 2) {
                pos = top
                top = (top + 1)
                for (pos > 0) {
                    par = ((pos - 1) / 2)
                    if (heap[par] >= x) {
                        break
                    }
                    heap[pos] = heap[par]
                    pos = par
                }
                heap[pos] = x
                t = (t + 1)
            }
            cost = ((cost + heap[0]) - x)
            top = (top - 1)
            last = heap[top]
            pos = 0
            for (((2 * pos) + 1) < top) {
                child = ((2 * pos) + 1)
                if (((child + 1) < top) && (heap[(child + 1)] > heap[child])) {
                    child = (child + 1)
                }
                if (heap[child] <= last) {
                    break
                }
                heap[pos] = heap[child]
                pos = child
            }
            heap[pos] = last
            if (side == 0) {
                lc[j] = cost
                lh[j] = (heap[0] + i)
            } else {
                rc[j] = cost
                rh[j] = (heap[0] + i)
            }
            i = (i + 1)
        }
        side = (side + 1)
    }
    ans = 9000000000000000
    i = 1
    for ((i + 1) < n) {
        ans = min(ans, ((lc[(i - 1)] + rc[(i + 1)]) + max(0, ((max(lh[(i - 1)], rh[(i + 1)]) + 1) - int64(nums[i])))))
        i = (i + 1)
    }
    return int(ans)
}
