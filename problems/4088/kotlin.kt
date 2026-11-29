class Solution {
    fun peakValleyDifference(nums: IntArray): Int {
        var ans = 0
        for (i in 1 until nums.lastIndex) {
            val a = nums[i-1]; val b = nums[i]; val c = nums[i+1]
            if (a < b && b > c) ans += b
            else if (a > b && b < c) ans -= b
        }
        return ans
    }
}
