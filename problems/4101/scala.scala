object Solution {
    def findDisappearedNumbers(nums: Array[Int], lower: Int, upper: Int): Array[Array[Int]] = {
        var n = 0L
        var i = 0L
        var zwidth = 0L
        var count = 0L
        var pre = 0L
        var zbase = 0L
        var zi = 0L
        var x = 0L
        var zmid = 0L
        var zend = 0L
        var zj = 0L
        var zk = 0L
        var a = Array.empty[Long]
        var scratch = Array.empty[Long]
        var out = Array.empty[Long]
        n = nums.length.toLong
        a = Array.fill[Long]((n).toInt)(0L)
        i = 0L
        while ((i < n)) {
            a((i).toInt) = nums((i).toInt).toLong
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
        out = Array.fill[Long](((2L * (n + 1L))).toInt)(0L)
        count = 0L
        pre = lower.toLong
        i = 0L
        while ((i < n)) {
            x = a((i).toInt)
            if (((x >= lower.toLong) && (x <= upper.toLong))) {
                if ((x > pre)) {
                    out(((2L * count)).toInt) = pre
                    out((((2L * count) + 1L)).toInt) = (x - 1L)
                    count = (count + 1L)
                }
                pre = math.max(pre, (x + 1L))
            }
            i = (i + 1L)
        }
        if ((pre <= upper.toLong)) {
            out(((2L * count)).toInt) = pre
            out((((2L * count) + 1L)).toInt) = upper.toLong
            count = (count + 1L)
        }
        return Array.tabulate((count).toInt) { iResult => Array(out(2*iResult).toInt,out(2*iResult+1).toInt) }
    }
}
