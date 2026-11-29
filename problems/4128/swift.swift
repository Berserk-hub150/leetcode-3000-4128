class Solution {
    func rangeWeightedSum(_ nums: [Int], _ queries: [[Int]]) -> [Int] {
        var n = 0
        var i = 0
        var count = 0
        var q = 0
        var j = 0
        var d = 0
        var wd = 0
        var op = 0
        var l = 0
        var r = 0
        var p = 0
        var total = 0
        var a: [Int] = []
        var s: [Int] = []
        var w: [Int] = []
        var out: [Int] = []
        n = nums.count
        a = Array(repeating: 0, count: n)
        s = Array(repeating: 0, count: (n + 1))
        w = Array(repeating: 0, count: (n + 1))
        i = 0
        while (i < n) {
            a[i] = nums[i]
            j = (i + 1)
            d = a[i]
            wd = (j * d)
            while (j <= n) {
                s[j] = (s[j] + d)
                w[j] = (w[j] + wd)
                j = (j + (j & (-j)))
            }
            i = (i + 1)
        }
        out = Array(repeating: 0, count: queries.count)
        count = 0
        q = 0
        while (q < queries.count) {
            op = queries[q][0]
            l = queries[q][1]
            r = queries[q][2]
            if (op == 1) {
                d = (r - a[l])
                a[l] = r
                j = (l + 1)
                wd = (j * d)
                while (j <= n) {
                    s[j] = (s[j] + d)
                    w[j] = (w[j] + wd)
                    j = (j + (j & (-j)))
                }
            } else {
                p = 0
                total = 0
                j = (r + 1)
                while (j > 0) {
                    p = (p + s[j])
                    total = (total + w[j])
                    j = (j - (j & (-j)))
                }
                j = l
                while (j > 0) {
                    p = (p - s[j])
                    total = (total - w[j])
                    j = (j - (j & (-j)))
                }
                out[count] = (total - (l * p))
                count = (count + 1)
            }
            q = (q + 1)
        }
        return Array(out.prefix(count))
    }
}
