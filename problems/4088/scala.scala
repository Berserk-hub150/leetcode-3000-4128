object Solution {
    def peakValleyDifference(nums: Array[Int]): Int = {
        var ans = 0
        for (i <- 1 until nums.length - 1) {
            val a = nums(i-1); val b = nums(i); val c = nums(i+1)
            if (a < b && b > c) ans += b
            else if (a > b && b < c) ans -= b
        }
        ans
    }
}
