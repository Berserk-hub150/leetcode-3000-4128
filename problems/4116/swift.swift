class Solution {
    func assignUmbrella(_ rain: [Int]) -> [String] {
        var n = 0
        var a = 0
        var b = 0
        var i = 0
        var out: [Int] = []
        n = rain.count
        out = Array(repeating: 0, count: n)
        a = 0
        b = 0
        i = 0
        while (i < n) {
            if (rain[i] == 0) {
                out[i] = 0
            } else {
                if ((a <= b) && ((i + 1) < n) && (rain[(i + 1)] == 1)) {
                    out[i] = 1
                    a = (a + 1)
                } else {
                    out[i] = 2
                    b = (b + 1)
                }
            }
            i = (i + 1)
        }
        return (0..<n).map { iResult in ["None","Alice","Bob"][out[iResult]] }
    }
}
