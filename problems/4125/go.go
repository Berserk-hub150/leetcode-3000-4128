func findMirrorException(nums []int) int {
    var n int64
    var i int64
    var zwidth int64
    var zbase int64
    var zi int64
    var x int64
    var rev int64
    var qlo int64
    var qhi int64
    var idx int64
    var zmid int64
    var zend int64
    var zj int64
    var zk int64
    var qmid int64
    var a []int64
    var scratch []int64
    n = int64(len(nums))
    a = make([]int64, n)
    for fill := range a { a[fill] = 0 }
    i = 0
    for (i < n) {
        a[i] = int64(nums[i])
        i = (i + 1)
    }
    scratch = make([]int64, n)
    for fill := range scratch { scratch[fill] = 0 }
    zwidth = 1
    for (zwidth < n) {
        zbase = 0
        for (zbase < n) {
            zmid = min(n, (zbase + zwidth))
            zend = min(n, (zbase + (2 * zwidth)))
            zi = zbase
            zj = zmid
            zk = zbase
            for (zk < zend) {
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
        for (zi < n) {
            a[zi] = scratch[zi]
            zi = (zi + 1)
        }
        zwidth = (zwidth * 2)
    }
    i = 0
    for (i < n) {
        x = int64(nums[i])
        rev = 0
        for (x > 0) {
            rev = ((rev * 10) + (x % 10))
            x = (x / 10)
        }
        qlo = 0
        qhi = n
        for (qlo < qhi) {
            qmid = ((qlo + qhi) / 2)
            if (a[qmid] < rev) {
                qlo = (qmid + 1)
            } else {
                qhi = qmid
            }
        }
        idx = qlo
        if ((idx == n) || (a[idx] != rev)) {
            return int(int64(nums[i]))
        }
        i = (i + 1)
    }
    return int((-1))
}
