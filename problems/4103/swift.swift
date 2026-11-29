class Solution {
    func canRemoveAll(_ types: [Int], _ colors: [Int], _ groupSize: [Int]) -> Bool {
        var n = 0
        var top = 0
        var i = 0
        var t = 0
        var c = 0
        var st: [Int] = []
        var sc: [Int] = []
        var counts: [Int] = []
        n = types.count
        st = Array(repeating: 0, count: n)
        sc = Array(repeating: 0, count: n)
        counts = Array(repeating: 0, count: n)
        top = 0
        i = 0
        while (i < n) {
            t = types[i]
            c = colors[i]
            if ((top == 0) || (st[(top - 1)] != t) || (sc[(top - 1)] != c)) {
                st[top] = t
                sc[top] = c
                counts[top] = 0
                top = (top + 1)
            }
            counts[(top - 1)] = (counts[(top - 1)] + 1)
            if (counts[(top - 1)] == groupSize[t]) {
                top = (top - 1)
            }
            i = (i + 1)
        }
        return (top == 0)
    }
}
