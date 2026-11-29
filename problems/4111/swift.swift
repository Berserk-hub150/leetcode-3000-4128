class Solution {
    func countConsistent(_ nums: [Int]) -> Int {
        var n = 0
        var ans = 0
        var i = 0
        var a = 0
        var b = 0
        var j = 0
        n = nums.count
        ans = 0
        i = 0
        while (i < n) {
            a = nums[i]
            b = a
            j = i
            while (j < n) {
                a = (a & nums[j])
                b = min(b, nums[j])
                if (a == b) {
                    ans = (ans + 1)
                }
                j = (j + 1)
            }
            i = (i + 1)
        }
        return ans
    }
}
