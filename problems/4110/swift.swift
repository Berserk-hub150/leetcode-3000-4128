class Solution {
    func maximumLength(_ nums: [Int], _ k: Int) -> Int {
        var n = 0
        var i = 0
        var zwidth = 0
        var ans = 0
        var zbase = 0
        var zi = 0
        var x = 0
        var y = 0
        var qalo = 0
        var qahi = 0
        var idx = 0
        var qblo = 0
        var qbhi = 0
        var j = 0
        var v = 0
        var zmid = 0
        var zend = 0
        var zj = 0
        var zk = 0
        var qamid = 0
        var qbmid = 0
        var a: [Int] = []
        var scratch: [Int] = []
        var dp: [Int] = []
        n = nums.count
        a = Array(repeating: 0, count: n)
        i = 0
        while (i < n) {
            a[i] = (nums[i] % k)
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
        dp = Array(repeating: 0, count: n)
        ans = 1
        i = 0
        while (i < n) {
            x = (nums[i] % k)
            y = ((k - x) % k)
            qalo = 0
            qahi = n
            while (qalo < qahi) {
                qamid = ((qalo + qahi) / 2)
                if (a[qamid] < x) {
                    qalo = (qamid + 1)
                } else {
                    qahi = qamid
                }
            }
            idx = qalo
            qblo = 0
            qbhi = n
            while (qblo < qbhi) {
                qbmid = ((qblo + qbhi) / 2)
                if (a[qbmid] < y) {
                    qblo = (qbmid + 1)
                } else {
                    qbhi = qbmid
                }
            }
            j = qblo
            v = 1
            if ((j < n) && (a[j] == y)) {
                v = (dp[j] + 1)
            }
            dp[idx] = max(dp[idx], v)
            ans = max(ans, v)
            i = (i + 1)
        }
        return ans
    }
}
