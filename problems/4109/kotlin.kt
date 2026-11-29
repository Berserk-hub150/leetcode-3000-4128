class Solution {
    fun countSuffix(nums: IntArray, target: IntArray): IntArray {
        var n = 0L
        var m = 0L
        var size = 0L
        var i = 0L
        var ks = 0L
        var zwidth = 0L
        var l = 0L
        var r = 0L
        var nonzero = 0L
        var count = 0L
        var lo = 0L
        var zbase = 0L
        var zi = 0L
        var x = 0L
        var qalo = 0L
        var qahi = 0L
        var idx = 0L
        var qblo = 0L
        var qbhi = 0L
        var start = 0L
        var zmid = 0L
        var zend = 0L
        var zj = 0L
        var zk = 0L
        var qamid = 0L
        var qbmid = 0L
        var qclo = 0L
        var qchi = 0L
        var qcmid = 0L
        var seq = LongArray(0)
        var keys = LongArray(0)
        var scratch = LongArray(0)
        var z = LongArray(0)
        var freq = LongArray(0)
        var out = LongArray(0)
        n = nums.size.toLong()
        m = target.size.toLong()
        size = ((n + m) + 1L)
        seq = LongArray((size).toInt()) { 0L }
        keys = LongArray(((n + m)).toInt()) { 0L }
        i = 0L
        while ((i < n)) {
            seq[(i).toInt()] = nums[(i).toInt()].toLong()
            keys[(i).toInt()] = nums[(i).toInt()].toLong()
            i = (i + 1L)
        }
        seq[(n).toInt()] = (-9000000000000000L)
        i = 0L
        while ((i < m)) {
            seq[(((n + 1L) + i)).toInt()] = target[(i).toInt()].toLong()
            keys[((n + i)).toInt()] = target[(i).toInt()].toLong()
            i = (i + 1L)
        }
        ks = (n + m)
        scratch = LongArray((ks).toInt()) { 0L }
        zwidth = 1L
        while ((zwidth < ks)) {
            zbase = 0L
            while ((zbase < ks)) {
                zmid = minOf(ks, (zbase + zwidth))
                zend = minOf(ks, (zbase + (2L * zwidth)))
                zi = zbase
                zj = zmid
                zk = zbase
                while ((zk < zend)) {
                    if (((zj >= zend) || ((zi < zmid) && (keys[(zi).toInt()] <= keys[(zj).toInt()])))) {
                        scratch[(zk).toInt()] = keys[(zi).toInt()]
                        zi = (zi + 1L)
                    } else {
                        scratch[(zk).toInt()] = keys[(zj).toInt()]
                        zj = (zj + 1L)
                    }
                    zk = (zk + 1L)
                }
                zbase = (zbase + (2L * zwidth))
            }
            zi = 0L
            while ((zi < ks)) {
                keys[(zi).toInt()] = scratch[(zi).toInt()]
                zi = (zi + 1L)
            }
            zwidth = (zwidth * 2L)
        }
        z = LongArray((size).toInt()) { 0L }
        l = 0L
        r = 0L
        i = 1L
        while ((i < size)) {
            if ((i <= r)) {
                z[(i).toInt()] = minOf(((r - i) + 1L), z[((i - l)).toInt()])
            }
            while ((((i + z[(i).toInt()]) < size) && (seq[(z[(i).toInt()]).toInt()] == seq[((i + z[(i).toInt()])).toInt()]))) {
                z[(i).toInt()] = (z[(i).toInt()] + 1L)
            }
            if ((((i + z[(i).toInt()]) - 1L) > r)) {
                l = i
                r = ((i + z[(i).toInt()]) - 1L)
            }
            i = (i + 1L)
        }
        freq = LongArray((ks).toInt()) { 0L }
        nonzero = 0L
        i = 0L
        while ((i < n)) {
            x = nums[(i).toInt()].toLong()
            qalo = 0L
            qahi = ks
            while ((qalo < qahi)) {
                qamid = ((qalo + qahi) / 2L)
                if ((keys[(qamid).toInt()] < x)) {
                    qalo = (qamid + 1L)
                } else {
                    qahi = qamid
                }
            }
            idx = qalo
            if ((freq[(idx).toInt()] == 0L)) {
                nonzero = (nonzero + 1L)
            }
            freq[(idx).toInt()] = (freq[(idx).toInt()] + 1L)
            i = (i + 1L)
        }
        out = LongArray((maxOf(0L, ((m - n) + 1L))).toInt()) { 0L }
        count = 0L
        lo = 0L
        i = 0L
        while ((i < m)) {
            x = target[(i).toInt()].toLong()
            if (((i > 0L) && (target[((i - 1L)).toInt()].toLong() < x))) {
                lo = i
            }
            qblo = 0L
            qbhi = ks
            while ((qblo < qbhi)) {
                qbmid = ((qblo + qbhi) / 2L)
                if ((keys[(qbmid).toInt()] < x)) {
                    qblo = (qbmid + 1L)
                } else {
                    qbhi = qbmid
                }
            }
            idx = qblo
            if ((freq[(idx).toInt()] == 0L)) {
                nonzero = (nonzero + 1L)
            }
            freq[(idx).toInt()] = (freq[(idx).toInt()] - 1L)
            if ((freq[(idx).toInt()] == 0L)) {
                nonzero = (nonzero - 1L)
            }
            start = ((i - n) + 1L)
            if ((start >= 0L)) {
                if ((nonzero == 0L)) {
                    out[(count).toInt()] = maxOf(0L, ((minOf(z[(((n + 1L) + start)).toInt()], (n - 1L)) - maxOf((lo - start), 0L)) + 1L))
                }
                count = (count + 1L)
                x = target[(start).toInt()].toLong()
                qclo = 0L
                qchi = ks
                while ((qclo < qchi)) {
                    qcmid = ((qclo + qchi) / 2L)
                    if ((keys[(qcmid).toInt()] < x)) {
                        qclo = (qcmid + 1L)
                    } else {
                        qchi = qcmid
                    }
                }
                idx = qclo
                if ((freq[(idx).toInt()] == 0L)) {
                    nonzero = (nonzero + 1L)
                }
                freq[(idx).toInt()] = (freq[(idx).toInt()] + 1L)
                if ((freq[(idx).toInt()] == 0L)) {
                    nonzero = (nonzero - 1L)
                }
            }
            i = (i + 1L)
        }
        return IntArray((count).toInt()) { iResult -> out[iResult].toInt() }
    }
}
