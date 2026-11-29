class Solution {
    fun minSetBits(nums: IntArray, k: Int): Int {
        var bits = 0L
        var mx = 0L
        var i = 0L
        var size = 0L
        var b = 0L
        var ans = 0L
        var y = 0L
        var x = 0L
        var mask = 0L
        var step = 0L
        var base = 0L
        var c = 0L
        var counts = LongArray(0)
        var bad = LongArray(0)
        bits = 1L
        mx = 0L
        i = 0L
        while ((i < nums.size.toLong())) {
            mx = maxOf(mx, nums[(i).toInt()].toLong())
            i = (i + 1L)
        }
        while (((1L shl (bits).toInt()) <= mx)) {
            bits = (bits + 1L)
        }
        size = (1L shl (bits).toInt())
        counts = LongArray((bits).toInt()) { 0L }
        bad = LongArray((size).toInt()) { 0L }
        i = 0L
        while ((i < nums.size.toLong())) {
            x = nums[(i).toInt()].toLong()
            b = 0L
            mask = 0L
            while ((b < bits)) {
                counts[(b).toInt()] = (counts[(b).toInt()] + ((x shr (b).toInt()) and 1L))
                if ((i >= k.toLong())) {
                    counts[(b).toInt()] = (counts[(b).toInt()] - ((nums[((i - k.toLong())).toInt()].toLong() shr (b).toInt()) and 1L))
                }
                if ((counts[(b).toInt()] == k.toLong())) {
                    mask = (mask or (1L shl (b).toInt()))
                }
                b = (b + 1L)
            }
            if ((i >= (k.toLong() - 1L))) {
                if ((mask == 0L)) {
                    return ((-1L)).toInt()
                }
                bad[(mask).toInt()] = 1L
            }
            i = (i + 1L)
        }
        b = 0L
        while ((b < bits)) {
            step = (1L shl (b).toInt())
            base = 0L
            while ((base < size)) {
                i = base
                while ((i < (base + step))) {
                    bad[((i + step)).toInt()] = (bad[((i + step)).toInt()] or bad[(i).toInt()])
                    i = (i + 1L)
                }
                base = (base + (2L * step))
            }
            b = (b + 1L)
        }
        ans = bits
        y = 1L
        while ((y < size)) {
            if ((bad[(((size - 1L) xor y)).toInt()] == 0L)) {
                c = 0L
                x = y
                while ((x > 0L)) {
                    x = (x and (x - 1L))
                    c = (c + 1L)
                }
                ans = minOf(ans, c)
            }
            y = (y + 1L)
        }
        return (ans).toInt()
    }
}
