class Solution {
    func findDisappearedNumbers(_ nums: [Int], _ lower: Int, _ upper: Int) -> [[Int]] {
        var n = 0
        var i = 0
        var zwidth = 0
        var count = 0
        var pre = 0
        var zbase = 0
        var zi = 0
        var x = 0
        var zmid = 0
        var zend = 0
        var zj = 0
        var zk = 0
        var a: [Int] = []
        var scratch: [Int] = []
        var out: [Int] = []
        n = nums.count
        a = Array(repeating: 0, count: n)
        i = 0
        while (i < n) {
            a[i] = nums[i]
            i = (i + 1)
        }
        scratch = Array(repeating: 0, count: n)
        zwidth = 1
        while (zwidth < n) {
            zbase = 0
            while (zbase < n) {
                zmid = min(n, (zbase + zwidth))
                zend = min(n, (zbase + (2 * zwidth)))
                zi = zbase
                zj = zmid
                zk = zbase
                while (zk < zend) {
                    if ((zj >= zend) || ((zi < zmid) && (a[zi] <= a[zj]))) {
                        scratch[zk] = a[zi]
                        zi = (zi + 1)
                    } else {
                        scratch[zk] = a[zj]
                        zj = (zj + 1)
                    }
                    zk = (zk + 1)
                }
                zbase = (zbase + (2 * zwidth))
            }
            zi = 0
            while (zi < n) {
                a[zi] = scratch[zi]
                zi = (zi + 1)
            }
            zwidth = (zwidth * 2)
        }
        out = Array(repeating: 0, count: (2 * (n + 1)))
        count = 0
        pre = lower
        i = 0
        while (i < n) {
            x = a[i]
            if ((x >= lower) && (x <= upper)) {
                if (x > pre) {
                    out[(2 * count)] = pre
                    out[((2 * count) + 1)] = (x - 1)
                    count = (count + 1)
                }
                pre = max(pre, (x + 1))
            }
            i = (i + 1)
        }
        if (pre <= upper) {
            out[(2 * count)] = pre
            out[((2 * count) + 1)] = upper
            count = (count + 1)
        }
        return (0..<count).map { iResult in [out[2*iResult],out[2*iResult+1]] }
    }
}
