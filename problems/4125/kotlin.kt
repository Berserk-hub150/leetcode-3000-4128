class Solution {
    fun findMirrorException(nums: IntArray): Int {
        var n = 0L
        var i = 0L
        var zwidth = 0L
        var zbase = 0L
        var zi = 0L
        var x = 0L
        var rev = 0L
        var qlo = 0L
        var qhi = 0L
        var idx = 0L
        var zmid = 0L
        var zend = 0L
        var zj = 0L
        var zk = 0L
        var qmid = 0L
        var a = LongArray(0)
        var scratch = LongArray(0)
        n = nums.size.toLong()
        a = LongArray((n).toInt()) { 0L }
        i = 0L
        while ((i < n)) {
            a[(i).toInt()] = nums[(i).toInt()].toLong()
            i = (i + 1L)
        }
        scratch = LongArray((n).toInt()) { 0L }
        zwidth = 1L
        while ((zwidth < n)) {
            zbase = 0L
            while ((zbase < n)) {
                zmid = minOf(n, (zbase + zwidth))
                zend = minOf(n, (zbase + (2L * zwidth)))
                zi = zbase
                zj = zmid
                zk = zbase
                while ((zk < zend)) {
                    if (((zj >= zend) || ((zi < zmid) && (a[(zi).toInt()] <= a[(zj).toInt()])))) {
                        scratch[(zk).toInt()] = a[(zi).toInt()]
                        zi = (zi + 1L)
                    } else {
                        scratch[(zk).toInt()] = a[(zj).toInt()]
                        zj = (zj + 1L)
                    }
                    zk = (zk + 1L)
                }
                zbase = (zbase + (2L * zwidth))
            }
            zi = 0L
            while ((zi < n)) {
                a[(zi).toInt()] = scratch[(zi).toInt()]
                zi = (zi + 1L)
            }
            zwidth = (zwidth * 2L)
        }
        i = 0L
        while ((i < n)) {
            x = nums[(i).toInt()].toLong()
            rev = 0L
            while ((x > 0L)) {
                rev = ((rev * 10L) + (x % 10L))
                x = (x / 10L)
            }
            qlo = 0L
            qhi = n
            while ((qlo < qhi)) {
                qmid = ((qlo + qhi) / 2L)
                if ((a[(qmid).toInt()] < rev)) {
                    qlo = (qmid + 1L)
                } else {
                    qhi = qmid
                }
            }
            idx = qlo
            if (((idx == n) || (a[(idx).toInt()] != rev))) {
                return (nums[(i).toInt()].toLong()).toInt()
            }
            i = (i + 1L)
        }
        return ((-1L)).toInt()
    }
}
