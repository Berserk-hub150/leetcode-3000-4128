class Solution {
    func peakValleyDifference(_ nums: [Int]) -> Int {
        guard nums.count >= 3 else { return 0 }
        var ans = 0
        for i in 1..<(nums.count - 1) {
            let a = nums[i-1], b = nums[i], c = nums[i+1]
            if a < b && b > c { ans += b }
            else if a > b && b < c { ans -= b }
        }
        return ans
    }
}
