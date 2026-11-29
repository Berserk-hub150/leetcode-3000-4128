class Solution {
    func countValidPrefixes(_ s: String) -> Int {
        var b = 0, ans = 0
        for c in s {
            b += c == "1" ? 1 : -1
            if abs(b) <= 1 { ans += 1 }
        }
        return ans
    }
}
