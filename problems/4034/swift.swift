class Solution {
    func minBishopMoves(_ source: [Int], _ target: [Int]) -> Int {
        let dr = source[0] - target[0], dc = source[1] - target[1]
        if (dr + dc) % 2 != 0 { return -1 }
        if abs(dr) == abs(dc) { return 1 }
        return 2
    }
}
