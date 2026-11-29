class Solution {
    func repeatedStringMatch(_ aInput: String, _ bInput: String, _ x: Int, _ y: Int) -> Bool {
        let b = Array(bInput.utf8)
        let a = Array(aInput.utf8)
        var n = 0
        var m = 0
        var u = 0
        var v = 0
        var length = 0
        var count = 0
        var i = 0
        var j = 0
        var t = 0
        var f: [Int] = []
        n = a.count
        m = b.count
        u = n
        v = m
        while (v > 0) {
            t = (u % v)
            u = v
            v = t
        }
        length = min((m * y), ((n + m) - u))
        count = n
        if (length == ((n + m) - u)) {
            count = u
        }
        count = min(count, (((n * x) - (m * y)) + 1))
        if (count <= 0) {
            return false
        }
        if (length == 0) {
            return true
        }
        f = Array(repeating: 0, count: length)
        i = 1
        j = 0
        while (i < length) {
            while ((j > 0) && (Int(b[(i % m)]) != Int(b[(j % m)]))) {
                j = f[(j - 1)]
            }
            if (Int(b[(i % m)]) == Int(b[(j % m)])) {
                j = (j + 1)
            }
            f[i] = j
            i = (i + 1)
        }
        j = 0
        i = 0
        while (i < ((length + count) - 1)) {
            while ((j > 0) && (Int(a[(i % n)]) != Int(b[(j % m)]))) {
                j = f[(j - 1)]
            }
            if (Int(a[(i % n)]) == Int(b[(j % m)])) {
                j = (j + 1)
            }
            if (j == length) {
                return true
            }
            i = (i + 1)
        }
        return false
    }
}
