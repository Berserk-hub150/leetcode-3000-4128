class Solution {
    func earliestActivationTimes(_ n: Int, _ edges: [[Int]], _ requiredSignals: [Int]) -> [Int] {
        var m = 0
        var i = 0
        var top = 0
        var u = 0
        var t = 0
        var e = 0
        var time = 0
        var v = 0
        var pos = 0
        var last = 0
        var lastv = 0
        var par = 0
        var child = 0
        var head: [Int] = []
        var nextEdge: [Int] = []
        var need: [Int] = []
        var out: [Int] = []
        var ht: [Int] = []
        var hv: [Int] = []
        m = edges.count
        head = Array(repeating: (-1), count: n)
        nextEdge = Array(repeating: 0, count: m)
        i = 0
        while (i < m) {
            u = edges[i][0]
            nextEdge[i] = head[u]
            head[u] = i
            i = (i + 1)
        }
        need = Array(repeating: 0, count: n)
        i = 0
        while (i < n) {
            need[i] = requiredSignals[i]
            i = (i + 1)
        }
        out = Array(repeating: (-1), count: n)
        out[0] = 0
        ht = Array(repeating: 0, count: (m + 1))
        hv = Array(repeating: 0, count: (m + 1))
        top = 0
        u = 0
        t = 0
        while (u >= 0) {
            e = head[u]
            while (e >= 0) {
                time = (t + edges[e][2])
                v = edges[e][1]
                pos = top
                top = (top + 1)
                while (pos > 0) {
                    par = ((pos - 1) / 2)
                    if (ht[par] <= time) {
                        break
                    }
                    ht[pos] = ht[par]
                    hv[pos] = hv[par]
                    pos = par
                }
                ht[pos] = time
                hv[pos] = v
                e = nextEdge[e]
            }
            u = (-1)
            while (top > 0) {
                time = ht[0]
                v = hv[0]
                top = (top - 1)
                last = ht[top]
                lastv = hv[top]
                pos = 0
                while (((2 * pos) + 1) < top) {
                    child = ((2 * pos) + 1)
                    if (((child + 1) < top) && (ht[(child + 1)] < ht[child])) {
                        child = (child + 1)
                    }
                    if (ht[child] >= last) {
                        break
                    }
                    ht[pos] = ht[child]
                    hv[pos] = hv[child]
                    pos = child
                }
                ht[pos] = last
                hv[pos] = lastv
                if (out[v] == (-1)) {
                    need[v] = (need[v] - 1)
                    if (need[v] == 0) {
                        out[v] = time
                        t = time
                        u = v
                        break
                    }
                }
            }
        }
        return Array(out.prefix(n))
    }
}
