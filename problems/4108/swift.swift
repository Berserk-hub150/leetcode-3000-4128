class Solution {
    func minCost(_ n: Int, _ colorsInput: String, _ edges: [[Int]]) -> Int {
        let colors = Array(colorsInput.utf8)
        var i = 0
        var endIndex = 0
        var total = 0
        var mn = 0
        var u = 0
        var v = 0
        var e = 0
        var head: [Int] = []
        var to: [Int] = []
        var nextEdge: [Int] = []
        var parent: [Int] = []
        var order: [Int] = []
        var size: [Int] = []
        var dp: [Int] = []
        head = Array(repeating: (-1), count: n)
        to = Array(repeating: 0, count: (2 * edges.count))
        nextEdge = Array(repeating: 0, count: (2 * edges.count))
        i = 0
        while (i < edges.count) {
            u = edges[i][0]
            v = edges[i][1]
            to[(2 * i)] = v
            nextEdge[(2 * i)] = head[u]
            head[u] = (2 * i)
            to[((2 * i) + 1)] = u
            nextEdge[((2 * i) + 1)] = head[v]
            head[v] = ((2 * i) + 1)
            i = (i + 1)
        }
        parent = Array(repeating: (-2), count: n)
        order = Array(repeating: 0, count: n)
        parent[0] = (-1)
        endIndex = 1
        i = 0
        while (i < endIndex) {
            u = order[i]
            e = head[u]
            while (e >= 0) {
                v = to[e]
                if (parent[v] == (-2)) {
                    parent[v] = u
                    order[endIndex] = v
                    endIndex = (endIndex + 1)
                }
                e = nextEdge[e]
            }
            i = (i + 1)
        }
        size = Array(repeating: 1, count: n)
        dp = Array(repeating: 0, count: n)
        total = 0
        mn = 0
        i = (n - 1)
        while (i >= 0) {
            u = order[i]
            e = head[u]
            while (e >= 0) {
                v = to[e]
                if (parent[v] == u) {
                    size[u] = (size[u] + size[v])
                    dp[u] = (dp[u] + min(0, dp[v]))
                }
                e = nextEdge[e]
            }
            if (Int(colors[u]) == 82) {
                total = (total + size[u])
                dp[u] = (dp[u] - size[u])
            } else {
                dp[u] = (dp[u] + size[u])
            }
            mn = min(mn, dp[u])
            i = (i - 1)
        }
        return (total + mn)
    }
}
