object Solution {
    def countValidSubstrings(s: String): Long = {
        var ans = 0L
        var last = 0L
        var i = 0L
        ans = 0L
        last = (-1L)
        i = 0L
        while ((i < s.length.toLong)) {
            if (((i >= 2L) && (s.charAt(((i - 2L)).toInt).toLong == 97L) && (s.charAt(((i - 1L)).toInt).toLong == 98L) && (s.charAt((i).toInt).toLong == 99L))) {
                last = (i - 2L)
            }
            ans = ((ans + i) - last)
            i = (i + 1L)
        }
        return ans
    }
}
