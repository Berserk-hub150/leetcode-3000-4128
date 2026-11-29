class Solution {
    fun findMismatchedSegments(s1: String, s2: String): List<List<String>> {
        var n = 0L
        var count = 0L
        var i = 0L
        var j = 0L
        var out = LongArray(0)
        n = s1.length.toLong()
        out = LongArray(((2L * n)).toInt()) { 0L }
        count = 0L
        i = 0L
        while ((i < n)) {
            if ((s1[(i).toInt()].code.toLong() == s2[(i).toInt()].code.toLong())) {
                i = (i + 1L)
            } else {
                j = (i + 1L)
                while (((j < n) && (s1[(j).toInt()].code.toLong() != s2[(j).toInt()].code.toLong()))) {
                    j = (j + 1L)
                }
                out[((2L * count)).toInt()] = i
                out[(((2L * count) + 1L)).toInt()] = j
                count = (count + 1L)
                i = j
            }
        }
        return List((count).toInt()) { iResult -> listOf(s1.substring(out[2*iResult].toInt(),out[2*iResult+1].toInt()),s2.substring(out[2*iResult].toInt(),out[2*iResult+1].toInt())) }
    }
}
