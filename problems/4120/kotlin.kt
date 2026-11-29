class Solution {
    fun countDominantElements(nums: IntArray): Int {
        val n = nums.size
        if (n == 1) return 1
        var ans = (if (nums[0] >= nums[1]) 1 else 0) + (if (nums[n-1] >= nums[n-2]) 1 else 0)
        for (i in 1 until n-1)
            if (2L*nums[i] >= nums[i-1].toLong()+nums[i+1]) ans++
        return ans
    }
}
