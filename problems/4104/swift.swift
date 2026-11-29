class Solution {
    func countValidSubstrings(_ sInput: String) -> Int {
        let s = Array(sInput.utf8)
        var a = 0
        var b = 0
        var c = 0
        var ans = 0
        var i = 0
        var x = 0
        a = (-1)
        b = (-1)
        c = (-1)
        ans = 0
        i = 0
        while (i < s.count) {
            x = Int(s[i])
            if (x == 97) {
                a = i
            } else {
                if (x == 98) {
                    b = a
                } else {
                    if (x == 99) {
                        c = b
                    }
                }
            }
            ans = ((ans + i) - c)
            i = (i + 1)
        }
        return ans
    }
}
