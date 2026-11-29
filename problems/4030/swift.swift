class Solution {
    func isPalindromic(_ s: String) -> Bool {
        let bytes = Array(s.utf8)
        for i in bytes.indices {
            for b in 0..<8 {
                if ((bytes[i] >> b) & 1) != ((bytes[bytes.count-1-i] >> (7-b)) & 1) { return false }
            }
        }
        return true
    }
}
