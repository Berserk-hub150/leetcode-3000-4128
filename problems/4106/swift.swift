class Solution {
    func findMismatchedSegments(_ s1Input: String, _ s2Input: String) -> [[String]] {
        let s1 = Array(s1Input.utf8)
        let s2 = Array(s2Input.utf8)
        var n = 0
        var count = 0
        var i = 0
        var j = 0
        var out: [Int] = []
        n = s1.count
        out = Array(repeating: 0, count: (2 * n))
        count = 0
        i = 0
        while (i < n) {
            if (Int(s1[i]) == Int(s2[i])) {
                i = (i + 1)
            } else {
                j = (i + 1)
                while ((j < n) && (Int(s1[j]) != Int(s2[j]))) {
                    j = (j + 1)
                }
                out[(2 * count)] = i
                out[((2 * count) + 1)] = j
                count = (count + 1)
                i = j
            }
        }
        return (0..<count).map { iResult in [String(decoding: s1[out[2*iResult]..<out[2*iResult+1]], as: UTF8.self),String(decoding: s2[out[2*iResult]..<out[2*iResult+1]], as: UTF8.self)] }
    }
}
