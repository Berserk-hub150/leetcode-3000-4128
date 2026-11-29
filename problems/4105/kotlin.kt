class Solution {
    fun repeatedStringMatch(a: String, b: String, x: Int, y: Int): Boolean {
        var n = 0L
        var m = 0L
        var u = 0L
        var v = 0L
        var length = 0L
        var count = 0L
        var i = 0L
        var j = 0L
        var t = 0L
        var f = LongArray(0)
        n = a.length.toLong()
        m = b.length.toLong()
        u = n
        v = m
        while ((v > 0L)) {
            t = (u % v)
            u = v
            v = t
        }
        length = minOf((m * y.toLong()), ((n + m) - u))
        count = n
        if ((length == ((n + m) - u))) {
            count = u
        }
        count = minOf(count, (((n * x.toLong()) - (m * y.toLong())) + 1L))
        if ((count <= 0L)) {
            return false
        }
        if ((length == 0L)) {
            return true
        }
        f = LongArray((length).toInt()) { 0L }
        i = 1L
        j = 0L
        while ((i < length)) {
            while (((j > 0L) && (b[((i % m)).toInt()].code.toLong() != b[((j % m)).toInt()].code.toLong()))) {
                j = f[((j - 1L)).toInt()]
            }
            if ((b[((i % m)).toInt()].code.toLong() == b[((j % m)).toInt()].code.toLong())) {
                j = (j + 1L)
            }
            f[(i).toInt()] = j
            i = (i + 1L)
        }
        j = 0L
        i = 0L
        while ((i < ((length + count) - 1L))) {
            while (((j > 0L) && (a[((i % n)).toInt()].code.toLong() != b[((j % m)).toInt()].code.toLong()))) {
                j = f[((j - 1L)).toInt()]
            }
            if ((a[((i % n)).toInt()].code.toLong() == b[((j % m)).toInt()].code.toLong())) {
                j = (j + 1L)
            }
            if ((j == length)) {
                return true
            }
            i = (i + 1L)
        }
        return false
    }
}
