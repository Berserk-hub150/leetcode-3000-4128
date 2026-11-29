object Solution {
    def minOperations(nums: Array[Int]): Int = {
        var n = 0L
        var side = 0L
        var ans = 0L
        var i = 0L
        var top = 0L
        var cost = 0L
        var j = 0L
        var v = 0L
        var x = 0L
        var t = 0L
        var last = 0L
        var pos = 0L
        var child = 0L
        var par = 0L
        var lc = Array.empty[Long]
        var lh = Array.empty[Long]
        var rc = Array.empty[Long]
        var rh = Array.empty[Long]
        var heap = Array.empty[Long]
        n = nums.length.toLong
        if ((n < 3L)) {
            return ((-1L)).toInt
        }
        lc = Array.fill[Long]((n).toInt)(0L)
        lh = Array.fill[Long]((n).toInt)(0L)
        rc = Array.fill[Long]((n).toInt)(0L)
        rh = Array.fill[Long]((n).toInt)(0L)
        heap = Array.fill[Long]((((2L * n) + 2L)).toInt)(0L)
        side = 0L
        while ((side < 2L)) {
            top = 0L
            cost = 0L
            i = 0L
            while ((i < n)) {
                j = i
                if ((side == 1L)) {
                    j = ((n - 1L) - i)
                }
                v = (nums((j).toInt).toLong - i)
                x = math.max(1L, v)
                cost = ((cost + x) - v)
                t = 0L
                while ((t < 2L)) {
                    pos = top
                    top = (top + 1L)
                    while ((pos > 0L)) {
                        par = ((pos - 1L) / 2L)
                        if ((heap((par).toInt) >= x)) {
                            break
                        }
                        heap((pos).toInt) = heap((par).toInt)
                        pos = par
                    }
                    heap((pos).toInt) = x
                    t = (t + 1L)
                }
                cost = ((cost + heap((0L).toInt)) - x)
                top = (top - 1L)
                last = heap((top).toInt)
                pos = 0L
                while ((((2L * pos) + 1L) < top)) {
                    child = ((2L * pos) + 1L)
                    if ((((child + 1L) < top) && (heap(((child + 1L)).toInt) > heap((child).toInt)))) {
                        child = (child + 1L)
                    }
                    if ((heap((child).toInt) <= last)) {
                        break
                    }
                    heap((pos).toInt) = heap((child).toInt)
                    pos = child
                }
                heap((pos).toInt) = last
                if ((side == 0L)) {
                    lc((j).toInt) = cost
                    lh((j).toInt) = (heap((0L).toInt) + i)
                } else {
                    rc((j).toInt) = cost
                    rh((j).toInt) = (heap((0L).toInt) + i)
                }
                i = (i + 1L)
            }
            side = (side + 1L)
        }
        ans = 9000000000000000L
        i = 1L
        while (((i + 1L) < n)) {
            ans = math.min(ans, ((lc(((i - 1L)).toInt) + rc(((i + 1L)).toInt)) + math.max(0L, ((math.max(lh(((i - 1L)).toInt), rh(((i + 1L)).toInt)) + 1L) - nums((i).toInt).toLong))))
            i = (i + 1L)
        }
        return (ans).toInt
    }
}
