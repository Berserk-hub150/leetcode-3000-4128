class Solution {
    func minSetBits(_ nums: [Int], _ k: Int) -> Int {
        var bits = 0
        var mx = 0
        var i = 0
        var size = 0
        var b = 0
        var ans = 0
        var y = 0
        var x = 0
        var mask = 0
        var step = 0
        var base = 0
        var c = 0
        var counts: [Int] = []
        var bad: [Int] = []
        bits = 1
        mx = 0
        i = 0
        while (i < nums.count) {
            mx = max(mx, nums[i])
            i = (i + 1)
        }
        while ((1 << bits) <= mx) {
            bits = (bits + 1)
        }
        size = (1 << bits)
        counts = Array(repeating: 0, count: bits)
        bad = Array(repeating: 0, count: size)
        i = 0
        while (i < nums.count) {
            x = nums[i]
            b = 0
            mask = 0
            while (b < bits) {
                counts[b] = (counts[b] + ((x >> b) & 1))
                if (i >= k) {
                    counts[b] = (counts[b] - ((nums[(i - k)] >> b) & 1))
                }
                if (counts[b] == k) {
                    mask = (mask | (1 << b))
                }
                b = (b + 1)
            }
            if (i >= (k - 1)) {
                if (mask == 0) {
                    return (-1)
                }
                bad[mask] = 1
            }
            i = (i + 1)
        }
        b = 0
        while (b < bits) {
            step = (1 << b)
            base = 0
            while (base < size) {
                i = base
                while (i < (base + step)) {
                    bad[(i + step)] = (bad[(i + step)] | bad[i])
                    i = (i + 1)
                }
                base = (base + (2 * step))
            }
            b = (b + 1)
        }
        ans = bits
        y = 1
        while (y < size) {
            if (bad[((size - 1) ^ y)] == 0) {
                c = 0
                x = y
                while (x > 0) {
                    x = (x & (x - 1))
                    c = (c + 1)
                }
                ans = min(ans, c)
            }
            y = (y + 1)
        }
        return ans
    }
}
