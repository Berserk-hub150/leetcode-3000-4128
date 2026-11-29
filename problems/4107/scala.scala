object Solution {
    def countSuffix(nums: Array[Int], target: Array[Int]): Int = {
        var n = 0L
        var i = 0L
        var zawidth = 0L
        var zbwidth = 0L
        var hi = 0L
        var lo = 0L
        var zabase = 0L
        var zai = 0L
        var zbbase = 0L
        var zbi = 0L
        var zamid = 0L
        var zaend = 0L
        var zaj = 0L
        var zak = 0L
        var zbmid = 0L
        var zbend = 0L
        var zbj = 0L
        var zbk = 0L
        var a = Array.empty[Long]
        var b = Array.empty[Long]
        var scratchA = Array.empty[Long]
        var scratchB = Array.empty[Long]
        n = nums.length.toLong
        a = Array.fill[Long]((n).toInt)(0L)
        b = Array.fill[Long]((n).toInt)(0L)
        i = 0L
        while ((i < n)) {
            a((i).toInt) = nums((i).toInt).toLong
            b((i).toInt) = target((i).toInt).toLong
            i = (i + 1L)
        }
        scratchA = Array.fill[Long]((n).toInt)(0L)
        zawidth = 1L
        while ((zawidth < n)) {
            zabase = 0L
            while ((zabase < n)) {
                zamid = math.min(n, (zabase + zawidth))
                zaend = math.min(n, (zabase + (2L * zawidth)))
                zai = zabase
                zaj = zamid
                zak = zabase
                while ((zak < zaend)) {
                    if (((zaj >= zaend) || ((zai < zamid) && (a((zai).toInt) <= a((zaj).toInt))))) {
                        scratchA((zak).toInt) = a((zai).toInt)
                        zai = (zai + 1L)
                    } else {
                        scratchA((zak).toInt) = a((zaj).toInt)
                        zaj = (zaj + 1L)
                    }
                    zak = (zak + 1L)
                }
                zabase = (zabase + (2L * zawidth))
            }
            zai = 0L
            while ((zai < n)) {
                a((zai).toInt) = scratchA((zai).toInt)
                zai = (zai + 1L)
            }
            zawidth = (zawidth * 2L)
        }
        scratchB = Array.fill[Long]((n).toInt)(0L)
        zbwidth = 1L
        while ((zbwidth < n)) {
            zbbase = 0L
            while ((zbbase < n)) {
                zbmid = math.min(n, (zbbase + zbwidth))
                zbend = math.min(n, (zbbase + (2L * zbwidth)))
                zbi = zbbase
                zbj = zbmid
                zbk = zbbase
                while ((zbk < zbend)) {
                    if (((zbj >= zbend) || ((zbi < zbmid) && (b((zbi).toInt) <= b((zbj).toInt))))) {
                        scratchB((zbk).toInt) = b((zbi).toInt)
                        zbi = (zbi + 1L)
                    } else {
                        scratchB((zbk).toInt) = b((zbj).toInt)
                        zbj = (zbj + 1L)
                    }
                    zbk = (zbk + 1L)
                }
                zbbase = (zbbase + (2L * zbwidth))
            }
            zbi = 0L
            while ((zbi < n)) {
                b((zbi).toInt) = scratchB((zbi).toInt)
                zbi = (zbi + 1L)
            }
            zbwidth = (zbwidth * 2L)
        }
        i = 0L
        while ((i < n)) {
            if ((a((i).toInt) != b((i).toInt))) {
                return (0L).toInt
            }
            i = (i + 1L)
        }
        hi = (n - 1L)
        i = 0L
        while ((i < n)) {
            if ((nums((i).toInt).toLong != target((i).toInt).toLong)) {
                hi = i
                break
            }
            i = (i + 1L)
        }
        lo = 0L
        i = (n - 1L)
        while ((i > 0L)) {
            if ((target(((i - 1L)).toInt).toLong < target((i).toInt).toLong)) {
                lo = i
                break
            }
            i = (i - 1L)
        }
        return (math.max(0L, ((hi - lo) + 1L))).toInt
    }
}
