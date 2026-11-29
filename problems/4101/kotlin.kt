class Solution {
    fun findDisappearedNumbers(nums: IntArray, lower: Int, upper: Int): Array<IntArray> {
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
        var a = LongArray(0)
        var scratch = LongArray(0)
        var out = LongArray(0)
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
        out = LongArray(((2L * (n + 1L))).toInt()) { 0L }
        count = 0L
        pre = lower.toLong()
        i = 0L
        while ((i < n)) {
            x = a[(i).toInt()]
            if (((x >= lower.toLong()) && (x <= upper.toLong()))) {
                if ((x > pre)) {
                    out[((2L * count)).toInt()] = pre
                    out[(((2L * count) + 1L)).toInt()] = (x - 1L)
                    count = (count + 1L)
                }
                pre = maxOf(pre, (x + 1L))
            }
            i = (i + 1L)
        }
        if ((pre <= upper.toLong())) {
            out[((2L * count)).toInt()] = pre
            out[(((2L * count) + 1L)).toInt()] = upper.toLong()
            count = (count + 1L)
        }
        return Array((count).toInt()) { iResult -> intArrayOf(out[2*iResult].toInt(), out[2*iResult+1].toInt()) }
    }
}
