class Solution {
    fun earliestActivationTimes(n: Int, edges: Array<IntArray>, requiredSignals: IntArray): LongArray {
        var m = 0L
        var i = 0L
        var top = 0L
        var u = 0L
        var t = 0L
        var e = 0L
        var time = 0L
        var v = 0L
        var pos = 0L
        var last = 0L
        var lastv = 0L
        var par = 0L
        var child = 0L
        var head = LongArray(0)
        var nextEdge = LongArray(0)
        var need = LongArray(0)
        var out = LongArray(0)
        var ht = LongArray(0)
        var hv = LongArray(0)
        m = edges.size.toLong()
        head = LongArray((n.toLong()).toInt()) { (-1L) }
        nextEdge = LongArray((m).toInt()) { 0L }
        i = 0L
        while ((i < m)) {
            u = edges[(i).toInt()][(0L).toInt()].toLong()
            nextEdge[(i).toInt()] = head[(u).toInt()]
            head[(u).toInt()] = i
            i = (i + 1L)
        }
        need = LongArray((n.toLong()).toInt()) { 0L }
        i = 0L
        while ((i < n.toLong())) {
            need[(i).toInt()] = requiredSignals[(i).toInt()].toLong()
            i = (i + 1L)
        }
        out = LongArray((n.toLong()).toInt()) { (-1L) }
        out[(0L).toInt()] = 0L
        ht = LongArray(((m + 1L)).toInt()) { 0L }
        hv = LongArray(((m + 1L)).toInt()) { 0L }
        top = 0L
        u = 0L
        t = 0L
        while ((u >= 0L)) {
            e = head[(u).toInt()]
            while ((e >= 0L)) {
                time = (t + edges[(e).toInt()][(2L).toInt()].toLong())
                v = edges[(e).toInt()][(1L).toInt()].toLong()
                pos = top
                top = (top + 1L)
                while ((pos > 0L)) {
                    par = ((pos - 1L) / 2L)
                    if ((ht[(par).toInt()] <= time)) {
                        break
                    }
                    ht[(pos).toInt()] = ht[(par).toInt()]
                    hv[(pos).toInt()] = hv[(par).toInt()]
                    pos = par
                }
                ht[(pos).toInt()] = time
                hv[(pos).toInt()] = v
                e = nextEdge[(e).toInt()]
            }
            u = (-1L)
            while ((top > 0L)) {
                time = ht[(0L).toInt()]
                v = hv[(0L).toInt()]
                top = (top - 1L)
                last = ht[(top).toInt()]
                lastv = hv[(top).toInt()]
                pos = 0L
                while ((((2L * pos) + 1L) < top)) {
                    child = ((2L * pos) + 1L)
                    if ((((child + 1L) < top) && (ht[((child + 1L)).toInt()] < ht[(child).toInt()]))) {
                        child = (child + 1L)
                    }
                    if ((ht[(child).toInt()] >= last)) {
                        break
                    }
                    ht[(pos).toInt()] = ht[(child).toInt()]
                    hv[(pos).toInt()] = hv[(child).toInt()]
                    pos = child
                }
                ht[(pos).toInt()] = last
                hv[(pos).toInt()] = lastv
                if ((out[(v).toInt()] == (-1L))) {
                    need[(v).toInt()] = (need[(v).toInt()] - 1L)
                    if ((need[(v).toInt()] == 0L)) {
                        out[(v).toInt()] = time
                        t = time
                        u = v
                        break
                    }
                }
            }
        }
        return LongArray((n.toLong()).toInt()) { iResult -> out[iResult] }
    }
}
