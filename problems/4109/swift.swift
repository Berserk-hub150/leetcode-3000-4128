class Solution {
    func countSuffix(_ nums: [Int], _ target: [Int]) -> [Int] {
        var n = 0
        var m = 0
        var size = 0
        var i = 0
        var ks = 0
        var zwidth = 0
        var l = 0
        var r = 0
        var nonzero = 0
        var count = 0
        var lo = 0
        var zbase = 0
        var zi = 0
        var x = 0
        var qalo = 0
        var qahi = 0
        var idx = 0
        var qblo = 0
        var qbhi = 0
        var start = 0
        var zmid = 0
        var zend = 0
        var zj = 0
        var zk = 0
        var qamid = 0
        var qbmid = 0
        var qclo = 0
        var qchi = 0
        var qcmid = 0
        var seq: [Int] = []
        var keys: [Int] = []
        var scratch: [Int] = []
        var z: [Int] = []
        var freq: [Int] = []
        var out: [Int] = []
        n = nums.count
        m = target.count
        size = ((n + m) + 1)
        seq = Array(repeating: 0, count: size)
        keys = Array(repeating: 0, count: (n + m))
        i = 0
        while (i < n) {
            seq[i] = nums[i]
            keys[i] = nums[i]
            i = (i + 1)
        }
        seq[n] = (-9000000000000000)
        i = 0
        while (i < m) {
            seq[((n + 1) + i)] = target[i]
            keys[(n + i)] = target[i]
            i = (i + 1)
        }
        ks = (n + m)
        scratch = Array(repeating: 0, count: ks)
        zwidth = 1
        while (zwidth < ks) {
            zbase = 0
            while (zbase < ks) {
                zmid = min(ks, (zbase + zwidth))
                zend = min(ks, (zbase + (2 * zwidth)))
                zi = zbase
                zj = zmid
                zk = zbase
                while (zk < zend) {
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
            while (zi < ks) {
                keys[zi] = scratch[zi]
                zi = (zi + 1)
            }
            zwidth = (zwidth * 2)
        }
        z = Array(repeating: 0, count: size)
        l = 0
        r = 0
        i = 1
        while (i < size) {
            if (i <= r) {
                z[i] = min(((r - i) + 1), z[(i - l)])
            }
            while (((i + z[i]) < size) && (seq[z[i]] == seq[(i + z[i])])) {
                z[i] = (z[i] + 1)
            }
            if (((i + z[i]) - 1) > r) {
                l = i
                r = ((i + z[i]) - 1)
            }
            i = (i + 1)
        }
        freq = Array(repeating: 0, count: ks)
        nonzero = 0
        i = 0
        while (i < n) {
            x = nums[i]
            qalo = 0
            qahi = ks
            while (qalo < qahi) {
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
        out = Array(repeating: 0, count: max(0, ((m - n) + 1)))
        count = 0
        lo = 0
        i = 0
        while (i < m) {
            x = target[i]
            if ((i > 0) && (target[(i - 1)] < x)) {
                lo = i
            }
            qblo = 0
            qbhi = ks
            while (qblo < qbhi) {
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
                x = target[start]
                qclo = 0
                qchi = ks
                while (qclo < qchi) {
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
        return Array(out.prefix(count))
    }
}
