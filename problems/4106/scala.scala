object Solution {
    def findMismatchedSegments(s1: String, s2: String): List[List[String]] = {
        var n = 0L
        var count = 0L
        var i = 0L
        var j = 0L
        var out = Array.empty[Long]
        n = s1.length.toLong
        out = Array.fill[Long](((2L * n)).toInt)(0L)
        count = 0L
        i = 0L
        while ((i < n)) {
            if ((s1.charAt((i).toInt).toLong == s2.charAt((i).toInt).toLong)) {
                i = (i + 1L)
            } else {
                j = (i + 1L)
                while (((j < n) && (s1.charAt((j).toInt).toLong != s2.charAt((j).toInt).toLong))) {
                    j = (j + 1L)
                }
                out(((2L * count)).toInt) = i
                out((((2L * count) + 1L)).toInt) = j
                count = (count + 1L)
                i = j
            }
        }
        return List.tabulate((count).toInt) { iResult => List(s1.substring(out(2*iResult).toInt,out(2*iResult+1).toInt),s2.substring(out(2*iResult).toInt,out(2*iResult+1).toInt)) }
    }
}
