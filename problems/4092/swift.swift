class Solution {
    func calculateScore(_ a: Int, _ b: Int) -> Int {
        let x = a.nonzeroBitCount, y = b.nonzeroBitCount
        return x >= y ? x*y : y/x
    }
}
