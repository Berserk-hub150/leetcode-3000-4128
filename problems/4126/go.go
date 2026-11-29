func countValidStrings(n int, k int) int {
    var modulus int64
    var first int64
    var ans int64
    var side int64
    var a int64
    var exp int64
    modulus = 1000000007
    first = min(int64(n), int64(k))
    ans = 1
    side = 0
    for (side < 2) {
        a = 26
        exp = first
        if (side == 1) {
            a = 25
            exp = (int64(n) - first)
        }
        for (exp > 0) {
            if ((exp % 2) == 1) {
                ans = ((ans * a) % modulus)
            }
            a = ((a * a) % modulus)
            exp = (exp / 2)
        }
        side = (side + 1)
    }
    return int(ans)
}
