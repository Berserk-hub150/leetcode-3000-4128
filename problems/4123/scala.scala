object Solution {
    def minCost(nums: Array[Int]): Long = {
        var n = 0L
        var even = 0L
        var odd = 0L
        var i = 0L
        var x = 0L
        var newEven = 0L
        n = nums.length.toLong
        even = 0L
        odd = 9000000000000000L
        i = 1L
        while (((i + 1L) < n)) {
            x = nums((i).toInt).toLong
            newEven = math.min(even, (odd + x))
            odd = math.min(odd, (even + x))
            even = newEven
            i = (i + 1L)
        }
        return ((nums((0L).toInt).toLong + nums(((n - 1L)).toInt).toLong) + even)
    }
}
