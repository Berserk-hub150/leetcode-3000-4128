class Solution {
    func countValidSubstrings(_ sInput: String) -> Int {
        let s = Array(sInput.utf8)
        var ans = 0
        var last = 0
        var i = 0
        ans = 0
        last = (-1)
        i = 0
        while (i < s.count) {
            if ((i >= 2) && (Int(s[(i - 2)]) == 97) && (Int(s[(i - 1)]) == 98) && (Int(s[i]) == 99)) {
                last = (i - 2)
            }
            ans = ((ans + i) - last)
            i = (i + 1)
        }
        return ans
    }
}
