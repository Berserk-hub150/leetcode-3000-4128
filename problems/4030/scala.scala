object Solution {
    def isPalindromic(s: String): Boolean = {
        for (i <- s.indices; b <- 0 until 8)
            if (((s.charAt(i).toInt >> b) & 1) != ((s.charAt(s.length-1-i).toInt >> (7-b)) & 1)) return false
        true
    }
}
