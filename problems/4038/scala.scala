object Solution {
    def countSpecialIntegers(nums: Array[Int]): Int = {
        val counts = Array.fill(101)(0)
        for (i <- nums.indices)
            if (i == 0 || nums(i) != nums(i-1)) counts(nums(i)) += 1
        counts.count(_ == 1)
    }
}
