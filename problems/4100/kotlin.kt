class Solution {
    fun minActivationCost(edges: Array<IntArray>, values: IntArray): Int {
        var n = 0L
        var i = 0L
        var ans = 0L
        var x = 0L
        var b = 0L
        var u = 0L
        var v = 0L
        var w = 0L
        var p = LongArray(0)
        var best = LongArray(0)
        n = values.size.toLong()
        p = LongArray((n).toInt()) { 0L }
        best = LongArray((n).toInt()) { 9000000000000000L }
        i = 0L
        while ((i < n)) {
            x = values[(i).toInt()].toLong()
            b = 0L
            while ((x > 0L)) {
                x = (x and (x - 1L))
                b = (1L - b)
            }
            p[(i).toInt()] = b
            i = (i + 1L)
        }
        ans = 9000000000000000L
        i = 0L
        while ((i < edges.size.toLong())) {
            u = edges[(i).toInt()][(0L).toInt()].toLong()
            v = edges[(i).toInt()][(1L).toInt()].toLong()
            w = edges[(i).toInt()][(2L).toInt()].toLong()
            if ((p[(u).toInt()] == p[(v).toInt()])) {
                ans = minOf(ans, w)
            } else {
                if ((p[(u).toInt()] > p[(v).toInt()])) {
                    u = v
                }
                ans = minOf(ans, (best[(u).toInt()] + w))
                best[(u).toInt()] = minOf(best[(u).toInt()], w)
            }
            i = (i + 1L)
        }
        if ((ans == 9000000000000000L)) {
            return ((-1L)).toInt()
        }
        return (ans).toInt()
    }
}
