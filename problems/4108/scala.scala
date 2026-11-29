object Solution {
    def minCost(n: Int, colors: String, edges: Array[Array[Int]]): Long = {
        var i = 0L
        var endIndex = 0L
        var total = 0L
        var mn = 0L
        var u = 0L
        var v = 0L
        var e = 0L
        var head = Array.empty[Long]
        var to = Array.empty[Long]
        var nextEdge = Array.empty[Long]
        var parent = Array.empty[Long]
        var order = Array.empty[Long]
        var size = Array.empty[Long]
        var dp = Array.empty[Long]
        head = Array.fill[Long]((n.toLong).toInt)((-1L))
        to = Array.fill[Long](((2L * edges.length.toLong)).toInt)(0L)
        nextEdge = Array.fill[Long](((2L * edges.length.toLong)).toInt)(0L)
        i = 0L
        while ((i < edges.length.toLong)) {
            u = edges((i).toInt)((0L).toInt).toLong
            v = edges((i).toInt)((1L).toInt).toLong
            to(((2L * i)).toInt) = v
            nextEdge(((2L * i)).toInt) = head((u).toInt)
            head((u).toInt) = (2L * i)
            to((((2L * i) + 1L)).toInt) = u
            nextEdge((((2L * i) + 1L)).toInt) = head((v).toInt)
            head((v).toInt) = ((2L * i) + 1L)
            i = (i + 1L)
        }
        parent = Array.fill[Long]((n.toLong).toInt)((-2L))
        order = Array.fill[Long]((n.toLong).toInt)(0L)
        parent((0L).toInt) = (-1L)
        endIndex = 1L
        i = 0L
        while ((i < endIndex)) {
            u = order((i).toInt)
            e = head((u).toInt)
            while ((e >= 0L)) {
                v = to((e).toInt)
                if ((parent((v).toInt) == (-2L))) {
                    parent((v).toInt) = u
                    order((endIndex).toInt) = v
                    endIndex = (endIndex + 1L)
                }
                e = nextEdge((e).toInt)
            }
            i = (i + 1L)
        }
        size = Array.fill[Long]((n.toLong).toInt)(1L)
        dp = Array.fill[Long]((n.toLong).toInt)(0L)
        total = 0L
        mn = 0L
        i = (n.toLong - 1L)
        while ((i >= 0L)) {
            u = order((i).toInt)
            e = head((u).toInt)
            while ((e >= 0L)) {
                v = to((e).toInt)
                if ((parent((v).toInt) == u)) {
                    size((u).toInt) = (size((u).toInt) + size((v).toInt))
                    dp((u).toInt) = (dp((u).toInt) + math.min(0L, dp((v).toInt)))
                }
                e = nextEdge((e).toInt)
            }
            if ((colors.charAt((u).toInt).toLong == 82L)) {
                total = (total + size((u).toInt))
                dp((u).toInt) = (dp((u).toInt) - size((u).toInt))
            } else {
                dp((u).toInt) = (dp((u).toInt) + size((u).toInt))
            }
            mn = math.min(mn, dp((u).toInt))
            i = (i - 1L)
        }
        return (total + mn)
    }
}
