class Solution {
    fun minCost(n: Int, colors: String, edges: Array<IntArray>): Long {
        var i = 0L
        var endIndex = 0L
        var total = 0L
        var mn = 0L
        var u = 0L
        var v = 0L
        var e = 0L
        var head = LongArray(0)
        var to = LongArray(0)
        var nextEdge = LongArray(0)
        var parent = LongArray(0)
        var order = LongArray(0)
        var size = LongArray(0)
        var dp = LongArray(0)
        head = LongArray((n.toLong()).toInt()) { (-1L) }
        to = LongArray(((2L * edges.size.toLong())).toInt()) { 0L }
        nextEdge = LongArray(((2L * edges.size.toLong())).toInt()) { 0L }
        i = 0L
        while ((i < edges.size.toLong())) {
            u = edges[(i).toInt()][(0L).toInt()].toLong()
            v = edges[(i).toInt()][(1L).toInt()].toLong()
            to[((2L * i)).toInt()] = v
            nextEdge[((2L * i)).toInt()] = head[(u).toInt()]
            head[(u).toInt()] = (2L * i)
            to[(((2L * i) + 1L)).toInt()] = u
            nextEdge[(((2L * i) + 1L)).toInt()] = head[(v).toInt()]
            head[(v).toInt()] = ((2L * i) + 1L)
            i = (i + 1L)
        }
        parent = LongArray((n.toLong()).toInt()) { (-2L) }
        order = LongArray((n.toLong()).toInt()) { 0L }
        parent[(0L).toInt()] = (-1L)
        endIndex = 1L
        i = 0L
        while ((i < endIndex)) {
            u = order[(i).toInt()]
            e = head[(u).toInt()]
            while ((e >= 0L)) {
                v = to[(e).toInt()]
                if ((parent[(v).toInt()] == (-2L))) {
                    parent[(v).toInt()] = u
                    order[(endIndex).toInt()] = v
                    endIndex = (endIndex + 1L)
                }
                e = nextEdge[(e).toInt()]
            }
            i = (i + 1L)
        }
        size = LongArray((n.toLong()).toInt()) { 1L }
        dp = LongArray((n.toLong()).toInt()) { 0L }
        total = 0L
        mn = 0L
        i = (n.toLong() - 1L)
        while ((i >= 0L)) {
            u = order[(i).toInt()]
            e = head[(u).toInt()]
            while ((e >= 0L)) {
                v = to[(e).toInt()]
                if ((parent[(v).toInt()] == u)) {
                    size[(u).toInt()] = (size[(u).toInt()] + size[(v).toInt()])
                    dp[(u).toInt()] = (dp[(u).toInt()] + minOf(0L, dp[(v).toInt()]))
                }
                e = nextEdge[(e).toInt()]
            }
            if ((colors[(u).toInt()].code.toLong() == 82L)) {
                total = (total + size[(u).toInt()])
                dp[(u).toInt()] = (dp[(u).toInt()] - size[(u).toInt()])
            } else {
                dp[(u).toInt()] = (dp[(u).toInt()] + size[(u).toInt()])
            }
            mn = minOf(mn, dp[(u).toInt()])
            i = (i - 1L)
        }
        return (total + mn)
    }
}
