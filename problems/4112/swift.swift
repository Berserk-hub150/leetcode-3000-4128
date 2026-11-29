class Solution {
    func maxScore(_ parent: [Int], _ op: [Int], _ score: [Int]) -> Int {
        var n = 0
        var i = 0
        var endIndex = 0
        var p = 0
        var u = 0
        var v = 0
        var tot = 0
        var mn = 0
        var head: [Int] = []
        var nextEdge: [Int] = []
        var order: [Int] = []
        var dp: [Int] = []
        n = parent.count
        head = Array(repeating: (-1), count: n)
        nextEdge = Array(repeating: (-1), count: n)
        i = 1
        while (i < n) {
            p = parent[i]
            nextEdge[i] = head[p]
            head[p] = i
            i = (i + 1)
        }
        order = Array(repeating: 0, count: n)
        endIndex = 1
        i = 0
        while (i < endIndex) {
            u = order[i]
            v = head[u]
            while (v >= 0) {
                order[endIndex] = v
                endIndex = (endIndex + 1)
                v = nextEdge[v]
            }
            i = (i + 1)
        }
        dp = Array(repeating: 0, count: n)
        i = (n - 1)
        while (i >= 0) {
            u = order[i]
            tot = score[u]
            v = head[u]
            mn = 9000000000000000
            while (v >= 0) {
                tot = (tot + dp[v])
                mn = min(mn, dp[v])
                v = nextEdge[v]
            }
            if (head[u] >= 0) {
                if (op[u] == 0) {
                    mn = min(0, mn)
                }
                tot = (tot - mn)
            }
            dp[u] = tot
            i = (i - 1)
        }
        return dp[0]
    }
}
