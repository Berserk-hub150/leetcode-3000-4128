class Solution {
    fun countSpecialIntegers(nums: IntArray): Int {
        val counts = IntArray(101)
        for (i in nums.indices)
            if (i == 0 || nums[i] != nums[i-1]) counts[nums[i]]++
        return counts.count { it == 1 }
    }
}
