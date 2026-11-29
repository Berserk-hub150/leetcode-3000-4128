object Solution {
    def maximumLength(nums: Array[Int], k: Int): Int = {
        var n = 0L
        var i = 0L
        var zwidth = 0L
        var ans = 0L
        var zbase = 0L
        var zi = 0L
        var x = 0L
        var y = 0L
        var qalo = 0L
        var qahi = 0L
        var idx = 0L
        var qblo = 0L
        var qbhi = 0L
        var j = 0L
        var v = 0L
        var zmid = 0L
        var zend = 0L
        var zj = 0L
        var zk = 0L
        var qamid = 0L
        var qbmid = 0L
        var a = Array.empty[Long]
        var scratch = Array.empty[Long]
        var dp = Array.empty[Long]
        n = nums.length.toLong
        a = Array.fill[Long]((n).toInt)(0L)
        i = 0L
        while ((i < n)) {
            a((i).toInt) = (nums((i).toInt).toLong % k.toLong)
            i = (i + 1L)
        }
        scratch = Array.fill[Long]((n).toInt)(0L)
        zwidth = 1L
        while ((zwidth < n)) {
            zbase = 0L
            while ((zbase < n)) {
                zmid = math.min(n, (zbase + zwidth))
                zend = math.min(n, (zbase + (2L * zwidth)))
                zi = zbase
                zj = zmid
                zk = zbase
                while ((zk < zend)) {
                    if (((zj >= zend) || ((zi < zmid) && (a((zi).toInt) <= a((zj).toInt))))) {
                        scratch((zk).toInt) = a((zi).toInt)
                        zi = (zi + 1L)
                    } else {
                        scratch((zk).toInt) = a((zj).toInt)
                        zj = (zj + 1L)
                    }
                    zk = (zk + 1L)
                }
                zbase = (zbase + (2L * zwidth))
            }
            zi = 0L
            while ((zi < n)) {
                a((zi).toInt) = scratch((zi).toInt)
                zi = (zi + 1L)
            }
            zwidth = (zwidth * 2L)
        }
        dp = Array.fill[Long]((n).toInt)(0L)
        ans = 1L
        i = 0L
        while ((i < n)) {
            x = (nums((i).toInt).toLong % k.toLong)
            y = ((k.toLong - x) % k.toLong)
            qalo = 0L
            qahi = n
            while ((qalo < qahi)) {
                qamid = ((qalo + qahi) / 2L)
                if ((a((qamid).toInt) < x)) {
                    qalo = (qamid + 1L)
                } else {
                    qahi = qamid
                }
            }
            idx = qalo
            qblo = 0L
            qbhi = n
            while ((qblo < qbhi)) {
                qbmid = ((qblo + qbhi) / 2L)
                if ((a((qbmid).toInt) < y)) {
                    qblo = (qbmid + 1L)
                } else {
                    qbhi = qbmid
                }
            }
            j = qblo
            v = 1L
            if (((j < n) && (a((j).toInt) == y))) {
                v = (dp((j).toInt) + 1L)
            }
            dp((idx).toInt) = math.max(dp((idx).toInt), v)
            ans = math.max(ans, v)
            i = (i + 1L)
        }
        return (ans).toInt
    }
}
