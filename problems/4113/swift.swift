class Solution {
    func maxDifference(_ nums: [Int]) -> Int {
        var n = 0
        var next1 = 0
        var next2 = 0
        var i = 0
        var x = 0
        var v = 0
        var s = 0
        var t = 0
        n = nums.count
        next1 = 0
        next2 = 0
        i = (n - 1)
        while (i >= 0) {
            x = nums[i]
            v = (x + next1)
            if ((x % 3) == 0) {
                v = (x - next1)
            }
            if ((i + 1) < n) {
                s = (x + nums[(i + 1)])
                t = (s + next2)
                if ((s % 3) == 0) {
                    t = (s - next2)
                }
                v = max(v, t)
            }
            next2 = next1
            next1 = v
            i = (i - 1)
        }
        return next1
    }
}
