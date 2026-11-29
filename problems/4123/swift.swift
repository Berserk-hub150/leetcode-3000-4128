class Solution {
    func minCost(_ nums: [Int]) -> Int {
        var n = 0
        var even = 0
        var odd = 0
        var i = 0
        var x = 0
        var newEven = 0
        n = nums.count
        even = 0
        odd = 9000000000000000
        i = 1
        while ((i + 1) < n) {
            x = nums[i]
            newEven = min(even, (odd + x))
            odd = min(odd, (even + x))
            even = newEven
            i = (i + 1)
        }
        return ((nums[0] + nums[(n - 1)]) + even)
    }
}
