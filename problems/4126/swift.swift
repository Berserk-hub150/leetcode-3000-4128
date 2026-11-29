class Solution {
    func countValidStrings(_ n: Int, _ k: Int) -> Int {
        var modulus = 0
        var first = 0
        var ans = 0
        var side = 0
        var a = 0
        var exp = 0
        modulus = 1000000007
        first = min(n, k)
        ans = 1
        side = 0
        while (side < 2) {
            a = 26
            exp = first
            if (side == 1) {
                a = 25
                exp = (n - first)
            }
            while (exp > 0) {
                if ((exp % 2) == 1) {
                    ans = ((ans * a) % modulus)
                }
                a = ((a * a) % modulus)
                exp = (exp / 2)
            }
            side = (side + 1)
        }
        return ans
    }
}
