class Solution {
    func minRange(_ a: Int, _ b: Int, _ c: Int) -> Int {
        var lo = 0
        var hi = 0
        var mid = 0
        lo = min(a, min(b, c))
        hi = max(a, max(b, c))
        mid = ((((a + b) + c) - lo) - hi)
        return min((hi - lo), mid)
    }
}
