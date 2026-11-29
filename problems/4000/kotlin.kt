class Solution {
    fun largestInteger(n: Int, s: Int): Int {
        if (s > n * 9) return -1
        val prefix = "9".repeat(s / 9) + if (s % 9 == 0) "" else (s % 9).toString()
        return prefix.padEnd(n, '0').toInt()
    }
}
