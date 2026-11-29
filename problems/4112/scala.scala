object Solution {
    def maxScore(parent: Array[Int], op: Array[Int], score: Array[Int]): Int = {
        var n = 0L
        var i = 0L
        var endIndex = 0L
        var p = 0L
        var u = 0L
        var v = 0L
        var tot = 0L
        var mn = 0L
        var head = Array.empty[Long]
        var nextEdge = Array.empty[Long]
        var order = Array.empty[Long]
        var dp = Array.empty[Long]
        n = parent.length.toLong
        head = Array.fill[Long]((n).toInt)((-1L))
        nextEdge = Array.fill[Long]((n).toInt)((-1L))
        i = 1L
        while ((i < n)) {
            p = parent((i).toInt).toLong
            nextEdge((i).toInt) = head((p).toInt)
            head((p).toInt) = i
            i = (i + 1L)
        }
        order = Array.fill[Long]((n).toInt)(0L)
        endIndex = 1L
        i = 0L
        while ((i < endIndex)) {
            u = order((i).toInt)
            v = head((u).toInt)
            while ((v >= 0L)) {
                order((endIndex).toInt) = v
                endIndex = (endIndex + 1L)
                v = nextEdge((v).toInt)
            }
            i = (i + 1L)
        }
        dp = Array.fill[Long]((n).toInt)(0L)
        i = (n - 1L)
        while ((i >= 0L)) {
            u = order((i).toInt)
            tot = score((u).toInt).toLong
            v = head((u).toInt)
            mn = 9000000000000000L
            while ((v >= 0L)) {
                tot = (tot + dp((v).toInt))
                mn = math.min(mn, dp((v).toInt))
                v = nextEdge((v).toInt)
            }
            if ((head((u).toInt) >= 0L)) {
                if ((op((u).toInt).toLong == 0L)) {
                    mn = math.min(0L, mn)
                }
                tot = (tot - mn)
            }
            dp((u).toInt) = tot
            i = (i - 1L)
        }
        return (dp((0L).toInt)).toInt
    }
}
