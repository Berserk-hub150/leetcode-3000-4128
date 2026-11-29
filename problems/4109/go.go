func countSuffix(nums []int, target []int) []int {
    var n int64
    var m int64
    var size int64
    var i int64
    var ks int64
    var zwidth int64
    var l int64
    var r int64
    var nonzero int64
    var count int64
    var lo int64
    var zbase int64
    var zi int64
    var x int64
    var qalo int64
    var qahi int64
    var idx int64
    var qblo int64
    var qbhi int64
    var start int64
    var zmid int64
    var zend int64
    var zj int64
    var zk int64
    var qamid int64
    var qbmid int64
    var qclo int64
    var qchi int64
    var qcmid int64
    var seq []int64
    var keys []int64
    var scratch []int64
    var z []int64
    var freq []int64
    var out []int64
    n = int64(len(nums))
    m = int64(len(target))
    size = ((n + m) + 1)
    seq = make([]int64, size)
    for fill := range seq { seq[fill] = 0 }
    keys = make([]int64, (n + m))
    for fill := range keys { keys[fill] = 0 }
    i = 0
    for (i < n) {
        seq[i] = int64(nums[i])
        keys[i] = int64(nums[i])
        i = (i + 1)
    }
    seq[n] = (-9000000000000000)
    i = 0
    for (i < m) {
        seq[((n + 1) + i)] = int64(target[i])
        keys[(n + i)] = int64(target[i])
        i = (i + 1)
    }
    ks = (n + m)
    scratch = make([]int64, ks)
    for fill := range scratch { scratch[fill] = 0 }
    zwidth = 1
    for (zwidth < ks) {
        zbase = 0
        for (zbase < ks) {
            zmid = min(ks, (zbase + zwidth))
            zend = min(ks, (zbase + (2 * zwidth)))
            zi = zbase
            zj = zmid
            zk = zbase
            for (zk < zend) {
                if ((zj >= zend) || ((zi < zmid) && (keys[zi] <= keys[zj]))) {
                    scratch[zk] = keys[zi]
                    zi = (zi + 1)
                } else {
                    scratch[zk] = keys[zj]
                    zj = (zj + 1)
                }
                zk = (zk + 1)
            }
            zbase = (zbase + (2 * zwidth))
        }
        zi = 0
        for (zi < ks) {
            keys[zi] = scratch[zi]
            zi = (zi + 1)
        }
        zwidth = (zwidth * 2)
    }
    z = make([]int64, size)
    for fill := range z { z[fill] = 0 }
    l = 0
    r = 0
    i = 1
    for (i < size) {
        if (i <= r) {
            z[i] = min(((r - i) + 1), z[(i - l)])
        }
        for (((i + z[i]) < size) && (seq[z[i]] == seq[(i + z[i])])) {
            z[i] = (z[i] + 1)
        }
        if (((i + z[i]) - 1) > r) {
            l = i
            r = ((i + z[i]) - 1)
        }
        i = (i + 1)
    }
    freq = make([]int64, ks)
    for fill := range freq { freq[fill] = 0 }
    nonzero = 0
    i = 0
    for (i < n) {
        x = int64(nums[i])
        qalo = 0
        qahi = ks
        for (qalo < qahi) {
            qamid = ((qalo + qahi) / 2)
            if (keys[qamid] < x) {
                qalo = (qamid + 1)
            } else {
                qahi = qamid
            }
        }
        idx = qalo
        if (freq[idx] == 0) {
            nonzero = (nonzero + 1)
        }
        freq[idx] = (freq[idx] + 1)
        i = (i + 1)
    }
    out = make([]int64, max(0, ((m - n) + 1)))
    for fill := range out { out[fill] = 0 }
    count = 0
    lo = 0
    i = 0
    for (i < m) {
        x = int64(target[i])
        if ((i > 0) && (int64(target[(i - 1)]) < x)) {
            lo = i
        }
        qblo = 0
        qbhi = ks
        for (qblo < qbhi) {
            qbmid = ((qblo + qbhi) / 2)
            if (keys[qbmid] < x) {
                qblo = (qbmid + 1)
            } else {
                qbhi = qbmid
            }
        }
        idx = qblo
        if (freq[idx] == 0) {
            nonzero = (nonzero + 1)
        }
        freq[idx] = (freq[idx] - 1)
        if (freq[idx] == 0) {
            nonzero = (nonzero - 1)
        }
        start = ((i - n) + 1)
        if (start >= 0) {
            if (nonzero == 0) {
                out[count] = max(0, ((min(z[((n + 1) + start)], (n - 1)) - max((lo - start), 0)) + 1))
            }
            count = (count + 1)
            x = int64(target[start])
            qclo = 0
            qchi = ks
            for (qclo < qchi) {
                qcmid = ((qclo + qchi) / 2)
                if (keys[qcmid] < x) {
                    qclo = (qcmid + 1)
                } else {
                    qchi = qcmid
                }
            }
            idx = qclo
            if (freq[idx] == 0) {
                nonzero = (nonzero + 1)
            }
            freq[idx] = (freq[idx] + 1)
            if (freq[idx] == 0) {
                nonzero = (nonzero - 1)
            }
        }
        i = (i + 1)
    }
    result := make([]int, count)
    for iResult := range result { result[iResult] = int(out[iResult]) }
    return result
}
