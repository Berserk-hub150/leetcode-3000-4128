class Solution {
    fun minOperations(nums: IntArray, locked: IntArray, k: Int): Int {
        var n = 0L
        var inv = 0L
        var i = 0L
        var cnt = 0L
        var mx = 0L
        var start = 0L
        var x = 0L
        var j = 0L
        var bit = LongArray(0)
        n = nums.size.toLong()
        bit = LongArray(((n + 1L)).toInt()) { 0L }
        inv = 0L
        i = (n - 1L)
        while ((i >= 0L)) {
            x = (nums[(i).toInt()].toLong() - 1L)
            while ((x > 0L)) {
                inv = (inv + bit[(x).toInt()])
                x = (x - (x and (-x)))
            }
            x = nums[(i).toInt()].toLong()
            while ((x <= n)) {
                bit[(x).toInt()] = (bit[(x).toInt()] + 1L)
                x = (x + (x and (-x)))
            }
            i = (i - 1L)
        }
        cnt = 0L
        mx = 0L
        start = 0L
        i = 0L
        while ((i < n)) {
            mx = maxOf(mx, nums[(i).toInt()].toLong())
            if ((mx == (i + 1L))) {
                if ((i > start)) {
                    j = start
                    while ((j <= i)) {
                        cnt = (cnt + locked[(j).toInt()].toLong())
                        j = (j + 1L)
                    }
                }
                start = (i + 1L)
            }
            i = (i + 1L)
        }
        if ((cnt > k.toLong())) {
            return ((-1L)).toInt()
        }
        return ((cnt + inv)).toInt()
    }
}
