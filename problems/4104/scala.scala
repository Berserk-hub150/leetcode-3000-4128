object Solution {
    def countValidSubstrings(s: String): Long = {
        var a = 0L
        var b = 0L
        var c = 0L
        var ans = 0L
        var i = 0L
        var x = 0L
        a = (-1L)
        b = (-1L)
        c = (-1L)
        ans = 0L
        i = 0L
        while ((i < s.length.toLong)) {
            x = s.charAt((i).toInt).toLong
            if ((x == 97L)) {
                a = i
            } else {
                if ((x == 98L)) {
                    b = a
                } else {
                    if ((x == 99L)) {
                        c = b
                    }
                }
            }
            ans = ((ans + i) - c)
            i = (i + 1L)
        }
        return ans
    }
}
