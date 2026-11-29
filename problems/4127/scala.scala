object Solution {
    def maxRevenue(positions: Array[Int], revenue: Array[Int], gap: Int, boost: Long): Long = {
        var n = 0L
        var i = 0L
        var width = 0L
        var ans = 0L
        var base = 0L
        var lo = 0L
        var hi = 0L
        var left = 0L
        var mid = 0L
        var endIndex = 0L
        var j = 0L
        var k = 0L
        var x = Array.empty[Long]
        var a = Array.empty[Long]
        var sx = Array.empty[Long]
        var sa = Array.empty[Long]
        var pre = Array.empty[Long]
        var suf = Array.empty[Long]
        n = positions.length.toLong
        x = Array.fill[Long]((n).toInt)(0L)
        a = Array.fill[Long]((n).toInt)(0L)
        i = 0L
        while ((i < n)) {
            x((i).toInt) = positions((i).toInt).toLong
            a((i).toInt) = revenue((i).toInt).toLong
            i = (i + 1L)
        }
        sx = Array.fill[Long]((n).toInt)(0L)
        sa = Array.fill[Long]((n).toInt)(0L)
        width = 1L
        while ((width < n)) {
            base = 0L
            while ((base < n)) {
                mid = math.min(n, (base + width))
                endIndex = math.min(n, (base + (2L * width)))
                i = base
                j = mid
                k = base
                while ((k < endIndex)) {
                    if (((j >= endIndex) || ((i < mid) && (x((i).toInt) <= x((j).toInt))))) {
                        sx((k).toInt) = x((i).toInt)
                        sa((k).toInt) = a((i).toInt)
                        i = (i + 1L)
                    } else {
                        sx((k).toInt) = x((j).toInt)
                        sa((k).toInt) = a((j).toInt)
                        j = (j + 1L)
                    }
                    k = (k + 1L)
                }
                base = (base + (2L * width))
            }
            i = 0L
            while ((i < n)) {
                x((i).toInt) = sx((i).toInt)
                a((i).toInt) = sa((i).toInt)
                i = (i + 1L)
            }
            width = (width * 2L)
        }
        pre = Array.fill[Long](((n + 1L)).toInt)(0L)
        suf = Array.fill[Long](((n + 1L)).toInt)(0L)
        i = 0L
        while ((i < n)) {
            lo = 0L
            hi = i
            while ((lo < hi)) {
                mid = ((lo + hi) / 2L)
                if ((x((mid).toInt) <= (x((i).toInt) - gap.toLong))) {
                    lo = (mid + 1L)
                } else {
                    hi = mid
                }
            }
            pre(((i + 1L)).toInt) = math.max(pre((i).toInt), (a((i).toInt) + pre((lo).toInt)))
            i = (i + 1L)
        }
        i = (n - 1L)
        while ((i >= 0L)) {
            lo = (i + 1L)
            hi = n
            while ((lo < hi)) {
                mid = ((lo + hi) / 2L)
                if ((x((mid).toInt) < (x((i).toInt) + gap.toLong))) {
                    lo = (mid + 1L)
                } else {
                    hi = mid
                }
            }
            suf((i).toInt) = math.max(suf(((i + 1L)).toInt), (a((i).toInt) + suf((lo).toInt)))
            i = (i - 1L)
        }
        ans = pre((n).toInt)
        i = 0L
        while ((i < n)) {
            lo = 0L
            hi = i
            while ((lo < hi)) {
                mid = ((lo + hi) / 2L)
                if ((x((mid).toInt) <= (x((i).toInt) - (2L * gap.toLong)))) {
                    lo = (mid + 1L)
                } else {
                    hi = mid
                }
            }
            left = lo
            lo = (i + 1L)
            hi = n
            while ((lo < hi)) {
                mid = ((lo + hi) / 2L)
                if ((x((mid).toInt) < (x((i).toInt) + (2L * gap.toLong)))) {
                    lo = (mid + 1L)
                } else {
                    hi = mid
                }
            }
            ans = math.max(ans, ((pre((left).toInt) + (a((i).toInt) * boost)) + suf((lo).toInt)))
            i = (i + 1L)
        }
        return ans
    }
}
