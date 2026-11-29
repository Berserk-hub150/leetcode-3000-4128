class Solution {
    func countDominantElements(_ nums: [Int]) -> Int {
        let n = nums.count
        if n == 1 { return 1 }
        var ans = (nums[0] >= nums[1] ? 1 : 0) + (nums[n-1] >= nums[n-2] ? 1 : 0)
        for i in 1..<(n-1) {
            if 2*nums[i] >= nums[i-1]+nums[i+1] { ans += 1 }
        }
        return ans
    }
}
