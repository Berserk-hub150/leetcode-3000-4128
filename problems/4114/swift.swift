class Solution {
    func countConsistent(_ nums: [Int]) -> Int {
        var n = 0
        var top = 0
        var i = 0
        var ans = 0
        var x = 0
        var right = 0
        var left: [Int] = []
        var st: [Int] = []
        n = nums.count
        left = Array(repeating: (-1), count: n)
        st = Array(repeating: 0, count: n)
        top = 0
        i = 0
        while (i < n) {
            x = nums[i]
            while ((top > 0) && ((nums[st[(top - 1)]] & x) == x)) {
                top = (top - 1)
            }
            if (top > 0) {
                left[i] = st[(top - 1)]
            }
            st[top] = i
            top = (top + 1)
            i = (i + 1)
        }
        top = 0
        ans = 0
        i = (n - 1)
        while (i >= 0) {
            x = nums[i]
            while ((top > 0) && (nums[st[(top - 1)]] != x) && ((nums[st[(top - 1)]] & x) == x)) {
                top = (top - 1)
            }
            right = n
            if (top > 0) {
                right = st[(top - 1)]
            }
            ans = (ans + ((i - left[i]) * (right - i)))
            st[top] = i
            top = (top + 1)
            i = (i - 1)
        }
        return ans
    }
}
