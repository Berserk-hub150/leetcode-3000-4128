class Solution {
    fun minOperations(nums: IntArray): Int {
        var n = 0L
        var side = 0L
        var ans = 0L
        var i = 0L
        var top = 0L
        var cost = 0L
        var j = 0L
        var v = 0L
        var x = 0L
        var t = 0L
        var last = 0L
        var pos = 0L
        var child = 0L
        var par = 0L
        var lc = LongArray(0)
        var lh = LongArray(0)
        var rc = LongArray(0)
        var rh = LongArray(0)
        var heap = LongArray(0)
        n = nums.size.toLong()
        if ((n < 3L)) {
            return ((-1L)).toInt()
        }
        lc = LongArray((n).toInt()) { 0L }
        lh = LongArray((n).toInt()) { 0L }
        rc = LongArray((n).toInt()) { 0L }
        rh = LongArray((n).toInt()) { 0L }
        heap = LongArray((((2L * n) + 2L)).toInt()) { 0L }
        side = 0L
        while ((side < 2L)) {
            top = 0L
            cost = 0L
            i = 0L
            while ((i < n)) {
                j = i
                if ((side == 1L)) {
                    j = ((n - 1L) - i)
                }
                v = (nums[(j).toInt()].toLong() - i)
                x = maxOf(1L, v)
                cost = ((cost + x) - v)
                t = 0L
                while ((t < 2L)) {
                    pos = top
                    top = (top + 1L)
                    while ((pos > 0L)) {
                        par = ((pos - 1L) / 2L)
                        if ((heap[(par).toInt()] >= x)) {
                            break
                        }
                        heap[(pos).toInt()] = heap[(par).toInt()]
                        pos = par
                    }
                    heap[(pos).toInt()] = x
                    t = (t + 1L)
                }
                cost = ((cost + heap[(0L).toInt()]) - x)
                top = (top - 1L)
                last = heap[(top).toInt()]
                pos = 0L
                while ((((2L * pos) + 1L) < top)) {
                    child = ((2L * pos) + 1L)
                    if ((((child + 1L) < top) && (heap[((child + 1L)).toInt()] > heap[(child).toInt()]))) {
                        child = (child + 1L)
                    }
                    if ((heap[(child).toInt()] <= last)) {
                        break
                    }
                    heap[(pos).toInt()] = heap[(child).toInt()]
                    pos = child
                }
                heap[(pos).toInt()] = last
                if ((side == 0L)) {
                    lc[(j).toInt()] = cost
                    lh[(j).toInt()] = (heap[(0L).toInt()] + i)
                } else {
                    rc[(j).toInt()] = cost
                    rh[(j).toInt()] = (heap[(0L).toInt()] + i)
                }
                i = (i + 1L)
            }
            side = (side + 1L)
        }
        ans = 9000000000000000L
        i = 1L
        while (((i + 1L) < n)) {
            ans = minOf(ans, ((lc[((i - 1L)).toInt()] + rc[((i + 1L)).toInt()]) + maxOf(0L, ((maxOf(lh[((i - 1L)).toInt()], rh[((i + 1L)).toInt()]) + 1L) - nums[(i).toInt()].toLong()))))
            i = (i + 1L)
        }
        return (ans).toInt()
    }
}
