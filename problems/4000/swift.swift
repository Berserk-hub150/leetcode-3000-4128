class Solution {
    func largestInteger(_ n: Int, _ s: Int) -> Int {
        guard s <= 9 * n else { return -1 }
        var result = 0
        var left = s
        for _ in 0..<n {
            let digit = min(left, 9)
            result = 10 * result + digit
            left -= digit
        }
        return result
    }
}
