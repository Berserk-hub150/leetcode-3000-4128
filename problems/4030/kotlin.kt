class Solution {
    fun isPalindromic(s: String): Boolean {
        for (i in s.indices)
            for (b in 0..7)
                if (((s[i].code shr b) and 1) != ((s[s.lastIndex-i].code shr (7-b)) and 1)) return false
        return true
    }
}
