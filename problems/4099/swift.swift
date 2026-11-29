class Solution {
    func minOperations(_ nums: [Int], _ locked: [Int], _ k: Int) -> Int {
        var n = 0
        var inv = 0
        var i = 0
        var cnt = 0
        var mx = 0
        var start = 0
        var x = 0
        var j = 0
        var bit: [Int] = []
        n = nums.count
        bit = Array(repeating: 0, count: (n + 1))
        inv = 0
        i = (n - 1)
        while (i >= 0) {
            x = (nums[i] - 1)
            while (x > 0) {
                inv = (inv + bit[x])
                x = (x - (x & (-x)))
            }
            x = nums[i]
            while (x <= n) {
                bit[x] = (bit[x] + 1)
                x = (x + (x & (-x)))
            }
            i = (i - 1)
        }
        cnt = 0
        mx = 0
        start = 0
        i = 0
        while (i < n) {
            mx = max(mx, nums[i])
            if (mx == (i + 1)) {
                if (i > start) {
                    j = start
                    while (j <= i) {
                        cnt = (cnt + locked[j])
                        j = (j + 1)
                    }
                }
                start = (i + 1)
            }
            i = (i + 1)
        }
        if (cnt > k) {
            return (-1)
        }
        return (cnt + inv)
    }
}
