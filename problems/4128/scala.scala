object Solution {
    def rangeWeightedSum(nums: Array[Int], queries: Array[Array[Int]]): Array[Long] = {
        var n = 0L
        var i = 0L
        var count = 0L
        var q = 0L
        var j = 0L
        var d = 0L
        var wd = 0L
        var op = 0L
        var l = 0L
        var r = 0L
        var p = 0L
        var total = 0L
        var a = Array.empty[Long]
        var s = Array.empty[Long]
        var w = Array.empty[Long]
        var out = Array.empty[Long]
        n = nums.length.toLong
        a = Array.fill[Long]((n).toInt)(0L)
        s = Array.fill[Long](((n + 1L)).toInt)(0L)
        w = Array.fill[Long](((n + 1L)).toInt)(0L)
        i = 0L
        while ((i < n)) {
            a((i).toInt) = nums((i).toInt).toLong
            j = (i + 1L)
            d = a((i).toInt)
            wd = (j * d)
            while ((j <= n)) {
                s((j).toInt) = (s((j).toInt) + d)
                w((j).toInt) = (w((j).toInt) + wd)
                j = (j + (j & (-j)))
            }
            i = (i + 1L)
        }
        out = Array.fill[Long]((queries.length.toLong).toInt)(0L)
        count = 0L
        q = 0L
        while ((q < queries.length.toLong)) {
            op = queries((q).toInt)((0L).toInt).toLong
            l = queries((q).toInt)((1L).toInt).toLong
            r = queries((q).toInt)((2L).toInt).toLong
            if ((op == 1L)) {
                d = (r - a((l).toInt))
                a((l).toInt) = r
                j = (l + 1L)
                wd = (j * d)
                while ((j <= n)) {
                    s((j).toInt) = (s((j).toInt) + d)
                    w((j).toInt) = (w((j).toInt) + wd)
                    j = (j + (j & (-j)))
                }
            } else {
                p = 0L
                total = 0L
                j = (r + 1L)
                while ((j > 0L)) {
                    p = (p + s((j).toInt))
                    total = (total + w((j).toInt))
                    j = (j - (j & (-j)))
                }
                j = l
                while ((j > 0L)) {
                    p = (p - s((j).toInt))
                    total = (total - w((j).toInt))
                    j = (j - (j & (-j)))
                }
                out((count).toInt) = (total - (l * p))
                count = (count + 1L)
            }
            q = (q + 1L)
        }
        return Array.tabulate((count).toInt) { iResult => out(iResult) }
    }
}
