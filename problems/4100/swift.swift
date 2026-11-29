class Solution {
    func minActivationCost(_ edges: [[Int]], _ values: [Int]) -> Int {
        var n = 0
        var i = 0
        var ans = 0
        var x = 0
        var b = 0
        var u = 0
        var v = 0
        var w = 0
        var p: [Int] = []
        var best: [Int] = []
        n = values.count
        p = Array(repeating: 0, count: n)
        best = Array(repeating: 9000000000000000, count: n)
        i = 0
        while (i < n) {
            x = values[i]
            b = 0
            while (x > 0) {
                x = (x & (x - 1))
                b = (1 - b)
            }
            p[i] = b
            i = (i + 1)
        }
        ans = 9000000000000000
        i = 0
        while (i < edges.count) {
            u = edges[i][0]
            v = edges[i][1]
            w = edges[i][2]
            if (p[u] == p[v]) {
                ans = min(ans, w)
            } else {
                if (p[u] > p[v]) {
                    u = v
                }
                ans = min(ans, (best[u] + w))
                best[u] = min(best[u], w)
            }
            i = (i + 1)
        }
        if (ans == 9000000000000000) {
            return (-1)
        }
        return ans
    }
}
