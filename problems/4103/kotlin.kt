class Solution {
    fun canRemoveAll(types: IntArray, colors: IntArray, groupSize: IntArray): Boolean {
        var n = 0L
        var top = 0L
        var i = 0L
        var t = 0L
        var c = 0L
        var st = LongArray(0)
        var sc = LongArray(0)
        var counts = LongArray(0)
        n = types.size.toLong()
        st = LongArray((n).toInt()) { 0L }
        sc = LongArray((n).toInt()) { 0L }
        counts = LongArray((n).toInt()) { 0L }
        top = 0L
        i = 0L
        while ((i < n)) {
            t = types[(i).toInt()].toLong()
            c = colors[(i).toInt()].toLong()
            if (((top == 0L) || (st[((top - 1L)).toInt()] != t) || (sc[((top - 1L)).toInt()] != c))) {
                st[(top).toInt()] = t
                sc[(top).toInt()] = c
                counts[(top).toInt()] = 0L
                top = (top + 1L)
            }
            counts[((top - 1L)).toInt()] = (counts[((top - 1L)).toInt()] + 1L)
            if ((counts[((top - 1L)).toInt()] == groupSize[(t).toInt()].toLong())) {
                top = (top - 1L)
            }
            i = (i + 1L)
        }
        return (top == 0L)
    }
}
