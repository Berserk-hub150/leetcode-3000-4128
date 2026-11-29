object Solution {
    def minCost(nums: Array[Int]): Long = {
        var n = 0L
        var ans = 0L
        var l = 0L
        var r = 0L
        var x = 0L
        n = nums.length.toLong
        ans = 9000000000000000L
        l = 0L
        r = 0L
        while ((r < n)) {
            x = nums((r).toInt).toLong
            if (((r == (n - 1L)) || (x != nums(((r + 1L)).toInt).toLong))) {
                if (((r > 0L) && (l < (n - 1L)))) {
                    ans = math.min(ans, ((((l + n) - r) - 1L) * x))
                }
                l = (r + 1L)
            }
            r = (r + 1L)
        }
        return ans
    }
}
