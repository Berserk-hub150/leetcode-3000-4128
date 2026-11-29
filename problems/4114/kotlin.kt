class Solution {
    fun countConsistent(nums: IntArray): Long {
        var n = 0L
        var top = 0L
        var i = 0L
        var ans = 0L
        var x = 0L
        var right = 0L
        var left = LongArray(0)
        var st = LongArray(0)
        n = nums.size.toLong()
        left = LongArray((n).toInt()) { (-1L) }
        st = LongArray((n).toInt()) { 0L }
        top = 0L
        i = 0L
        while ((i < n)) {
            x = nums[(i).toInt()].toLong()
            while (((top > 0L) && ((nums[(st[((top - 1L)).toInt()]).toInt()].toLong() and x) == x))) {
                top = (top - 1L)
            }
            if ((top > 0L)) {
                left[(i).toInt()] = st[((top - 1L)).toInt()]
            }
            st[(top).toInt()] = i
            top = (top + 1L)
            i = (i + 1L)
        }
        top = 0L
        ans = 0L
        i = (n - 1L)
        while ((i >= 0L)) {
            x = nums[(i).toInt()].toLong()
            while (((top > 0L) && (nums[(st[((top - 1L)).toInt()]).toInt()].toLong() != x) && ((nums[(st[((top - 1L)).toInt()]).toInt()].toLong() and x) == x))) {
                top = (top - 1L)
            }
            right = n
            if ((top > 0L)) {
                right = st[((top - 1L)).toInt()]
            }
            ans = (ans + ((i - left[(i).toInt()]) * (right - i)))
            st[(top).toInt()] = i
            top = (top + 1L)
            i = (i - 1L)
        }
        return ans
    }
}
