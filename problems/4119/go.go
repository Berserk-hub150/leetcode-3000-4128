func minSetBits(nums []int, k int) int {
    var bits int64
    var mx int64
    var i int64
    var size int64
    var b int64
    var ans int64
    var y int64
    var x int64
    var mask int64
    var step int64
    var base int64
    var c int64
    var counts []int64
    var bad []int64
    bits = 1
    mx = 0
    i = 0
    for (i < int64(len(nums))) {
        mx = max(mx, int64(nums[i]))
        i = (i + 1)
    }
    for ((1 << bits) <= mx) {
        bits = (bits + 1)
    }
    size = (1 << bits)
    counts = make([]int64, bits)
    for fill := range counts { counts[fill] = 0 }
    bad = make([]int64, size)
    for fill := range bad { bad[fill] = 0 }
    i = 0
    for (i < int64(len(nums))) {
        x = int64(nums[i])
        b = 0
        mask = 0
        for (b < bits) {
            counts[b] = (counts[b] + ((x >> b) & 1))
            if (i >= int64(k)) {
                counts[b] = (counts[b] - ((int64(nums[(i - int64(k))]) >> b) & 1))
            }
            if (counts[b] == int64(k)) {
                mask = (mask | (1 << b))
            }
            b = (b + 1)
        }
        if (i >= (int64(k) - 1)) {
            if (mask == 0) {
                return int((-1))
            }
            bad[mask] = 1
        }
        i = (i + 1)
    }
    b = 0
    for (b < bits) {
        step = (1 << b)
        base = 0
        for (base < size) {
            i = base
            for (i < (base + step)) {
                bad[(i + step)] = (bad[(i + step)] | bad[i])
                i = (i + 1)
            }
            base = (base + (2 * step))
        }
        b = (b + 1)
    }
    ans = bits
    y = 1
    for (y < size) {
        if (bad[((size - 1) ^ y)] == 0) {
            c = 0
            x = y
            for (x > 0) {
                x = (x & (x - 1))
                c = (c + 1)
            }
            ans = min(ans, c)
        }
        y = (y + 1)
    }
    return int(ans)
}
