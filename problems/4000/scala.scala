object Solution {
    def largestInteger(n: Int, s: Int): Int = {
        if (s > n * 9) return -1
        var remaining = s
        (0 until n).foldLeft(0) { (result, _) =>
            val digit = math.min(9, remaining)
            remaining -= digit
            result * 10 + digit
        }
    }
}
