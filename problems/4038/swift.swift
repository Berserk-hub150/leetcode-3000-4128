class Solution {
    func countSpecialIntegers(_ nums: [Int]) -> Int {
        var counts = [Int](repeating: 0, count: 101)
        for i in nums.indices {
            if i == 0 || nums[i] != nums[i-1] { counts[nums[i]] += 1 }
        }
        return counts.filter { $0 == 1 }.count
    }
}
