class Solution {
    func maxRevenue(_ positions: [Int], _ revenue: [Int], _ gap: Int, _ boost: Int) -> Int {
        var n = 0
        var i = 0
        var width = 0
        var ans = 0
        var base = 0
        var lo = 0
        var hi = 0
        var left = 0
        var mid = 0
        var endIndex = 0
        var j = 0
        var k = 0
        var x: [Int] = []
        var a: [Int] = []
        var sx: [Int] = []
        var sa: [Int] = []
        var pre: [Int] = []
        var suf: [Int] = []
        n = positions.count
        x = Array(repeating: 0, count: n)
        a = Array(repeating: 0, count: n)
        i = 0
        while (i < n) {
            x[i] = positions[i]
            a[i] = revenue[i]
            i = (i + 1)
        }
        sx = Array(repeating: 0, count: n)
        sa = Array(repeating: 0, count: n)
        width = 1
        while (width < n) {
            base = 0
            while (base < n) {
                mid = min(n, (base + width))
                endIndex = min(n, (base + (2 * width)))
                i = base
                j = mid
                k = base
                while (k < endIndex) {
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
            while (i < n) {
                x[i] = sx[i]
                a[i] = sa[i]
                i = (i + 1)
            }
            width = (width * 2)
        }
        pre = Array(repeating: 0, count: (n + 1))
        suf = Array(repeating: 0, count: (n + 1))
        i = 0
        while (i < n) {
            lo = 0
            hi = i
            while (lo < hi) {
                mid = ((lo + hi) / 2)
                if (x[mid] <= (x[i] - gap)) {
                    lo = (mid + 1)
                } else {
                    hi = mid
                }
            }
            pre[(i + 1)] = max(pre[i], (a[i] + pre[lo]))
            i = (i + 1)
        }
        i = (n - 1)
        while (i >= 0) {
            lo = (i + 1)
            hi = n
            while (lo < hi) {
                mid = ((lo + hi) / 2)
                if (x[mid] < (x[i] + gap)) {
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
        while (i < n) {
            lo = 0
            hi = i
            while (lo < hi) {
                mid = ((lo + hi) / 2)
                if (x[mid] <= (x[i] - (2 * gap))) {
                    lo = (mid + 1)
                } else {
                    hi = mid
                }
            }
            left = lo
            lo = (i + 1)
            hi = n
            while (lo < hi) {
                mid = ((lo + hi) / 2)
                if (x[mid] < (x[i] + (2 * gap))) {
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
}
