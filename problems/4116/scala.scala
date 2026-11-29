object Solution {
    def assignUmbrella(rain: Array[Int]): Array[String] = {
        var n = 0L
        var a = 0L
        var b = 0L
        var i = 0L
        var out = Array.empty[Long]
        n = rain.length.toLong
        out = Array.fill[Long]((n).toInt)(0L)
        a = 0L
        b = 0L
        i = 0L
        while ((i < n)) {
            if ((rain((i).toInt).toLong == 0L)) {
                out((i).toInt) = 0L
            } else {
                if (((a <= b) && ((i + 1L) < n) && (rain(((i + 1L)).toInt).toLong == 1L))) {
                    out((i).toInt) = 1L
                    a = (a + 1L)
                } else {
                    out((i).toInt) = 2L
                    b = (b + 1L)
                }
            }
            i = (i + 1L)
        }
        return Array.tabulate((n).toInt) { iResult => Array("None","Alice","Bob")(out(iResult).toInt) }
    }
}
