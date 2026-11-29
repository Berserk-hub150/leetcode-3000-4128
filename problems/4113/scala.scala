object Solution {
    def maxDifference(nums: Array[Int]): Long = {
        var n = 0L
        var next1 = 0L
        var next2 = 0L
        var i = 0L
        var x = 0L
        var v = 0L
        var s = 0L
        var t = 0L
        n = nums.length.toLong
        next1 = 0L
        next2 = 0L
        i = (n - 1L)
        while ((i >= 0L)) {
            x = nums((i).toInt).toLong
            v = (x + next1)
            if (((x % 3L) == 0L)) {
                v = (x - next1)
            }
            if (((i + 1L) < n)) {
                s = (x + nums(((i + 1L)).toInt).toLong)
                t = (s + next2)
                if (((s % 3L) == 0L)) {
                    t = (s - next2)
                }
                v = math.max(v, t)
            }
            next2 = next1
            next1 = v
            i = (i - 1L)
        }
        return next1
    }
}
