class Solution {
    func minCost(_ nums: [Int]) -> Int {
        var n = 0
        var ans = 0
        var l = 0
        var r = 0
        var x = 0
        n = nums.count
        ans = 9000000000000000
        l = 0
        r = 0
        while (r < n) {
            x = nums[r]
            if ((r == (n - 1)) || (x != nums[(r + 1)])) {
                if ((r > 0) && (l < (n - 1))) {
                    ans = min(ans, ((((l + n) - r) - 1) * x))
                }
                l = (r + 1)
            }
            r = (r + 1)
        }
        return ans
    }
}
