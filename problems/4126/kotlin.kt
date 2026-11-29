class Solution {
    fun countValidStrings(n: Int, k: Int): Int {
        var modulus = 0L
        var first = 0L
        var ans = 0L
        var side = 0L
        var a = 0L
        var exp = 0L
        modulus = 1000000007L
        first = minOf(n.toLong(), k.toLong())
        ans = 1L
        side = 0L
        while ((side < 2L)) {
            a = 26L
            exp = first
            if ((side == 1L)) {
                a = 25L
                exp = (n.toLong() - first)
            }
            while ((exp > 0L)) {
                if (((exp % 2L) == 1L)) {
                    ans = ((ans * a) % modulus)
                }
                a = ((a * a) % modulus)
                exp = (exp / 2L)
            }
            side = (side + 1L)
        }
        return (ans).toInt()
    }
}
