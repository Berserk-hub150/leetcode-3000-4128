object Solution {
    def countValidPrefixes(s: String): Int = {
        var b = 0
        var ans = 0
        for (c <- s) {
            b += (if (c == '1') 1 else -1)
            if (math.abs(b) <= 1) ans += 1
        }
        ans
    }
}
