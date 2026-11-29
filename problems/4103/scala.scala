object Solution {
    def canRemoveAll(types: Array[Int], colors: Array[Int], groupSize: Array[Int]): Boolean = {
        var n = 0L
        var top = 0L
        var i = 0L
        var t = 0L
        var c = 0L
        var st = Array.empty[Long]
        var sc = Array.empty[Long]
        var counts = Array.empty[Long]
        n = types.length.toLong
        st = Array.fill[Long]((n).toInt)(0L)
        sc = Array.fill[Long]((n).toInt)(0L)
        counts = Array.fill[Long]((n).toInt)(0L)
        top = 0L
        i = 0L
        while ((i < n)) {
            t = types((i).toInt).toLong
            c = colors((i).toInt).toLong
            if (((top == 0L) || (st(((top - 1L)).toInt) != t) || (sc(((top - 1L)).toInt) != c))) {
                st((top).toInt) = t
                sc((top).toInt) = c
                counts((top).toInt) = 0L
                top = (top + 1L)
            }
            counts(((top - 1L)).toInt) = (counts(((top - 1L)).toInt) + 1L)
            if ((counts(((top - 1L)).toInt) == groupSize((t).toInt).toLong)) {
                top = (top - 1L)
            }
            i = (i + 1L)
        }
        return (top == 0L)
    }
}
