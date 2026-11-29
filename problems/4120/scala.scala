object Solution {
    def countDominantElements(nums: Array[Int]): Int = {
        val n = nums.length
        if (n == 1) return 1
        var ans = (if (nums(0) >= nums(1)) 1 else 0) + (if (nums(n-1) >= nums(n-2)) 1 else 0)
        for (i <- 1 until n-1)
            if (2L*nums(i) >= nums(i-1).toLong+nums(i+1)) ans += 1
        ans
    }
}
