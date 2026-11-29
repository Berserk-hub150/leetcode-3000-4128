class Solution {
    func findMirrorException(_ nums: [Int]) -> Int {
        var n = 0
        var i = 0
        var zwidth = 0
        var zbase = 0
        var zi = 0
        var x = 0
        var rev = 0
        var qlo = 0
        var qhi = 0
        var idx = 0
        var zmid = 0
        var zend = 0
        var zj = 0
        var zk = 0
        var qmid = 0
        var a: [Int] = []
        var scratch: [Int] = []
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
        i = 0
        while (i < n) {
            x = nums[i]
            rev = 0
            while (x > 0) {
                rev = ((rev * 10) + (x % 10))
                x = (x / 10)
            }
            qlo = 0
            qhi = n
            while (qlo < qhi) {
                qmid = ((qlo + qhi) / 2)
                if (a[qmid] < rev) {
                    qlo = (qmid + 1)
                } else {
                    qhi = qmid
                }
            }
            idx = qlo
            if ((idx == n) || (a[idx] != rev)) {
                return nums[i]
            }
            i = (i + 1)
        }
        return (-1)
    }
}
