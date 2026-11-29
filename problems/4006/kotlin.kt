class Solution {
    fun countValidPrefixes(s: String): Int {
        var b = 0
        var ans = 0
        for (c in s) {
            b += if (c == '1') 1 else -1
            if (kotlin.math.abs(b) <= 1) ans++
        }
        return ans
    }
}
