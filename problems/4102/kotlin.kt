class Solution {
    fun countValidSubstrings(s: String): Long {
        var ans = 0L
        var last = 0L
        var i = 0L
        ans = 0L
        last = (-1L)
        i = 0L
        while ((i < s.length.toLong())) {
            if (((i >= 2L) && (s[((i - 2L)).toInt()].code.toLong() == 97L) && (s[((i - 1L)).toInt()].code.toLong() == 98L) && (s[(i).toInt()].code.toLong() == 99L))) {
                last = (i - 2L)
            }
            ans = ((ans + i) - last)
            i = (i + 1L)
        }
        return ans
    }
}
