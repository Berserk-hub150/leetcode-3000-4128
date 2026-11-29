object Solution {
    def sumOfGoodIntegers(n: Long, k: Long): Int = {
        var modulus = 0L
        var hi = 0L
        var lo = 0L
        var weight = 0L
        var ans = 0L
        var side = 0L
        var bound = 0L
        var ct0 = 0L
        var ct1 = 0L
        var sum0 = 0L
        var sum1 = 0L
        var w = 0L
        var total = 0L
        var bn = 0L
        var bv = 0L
        var nct0 = 0L
        var nct1 = 0L
        var nsum0 = 0L
        var nsum1 = 0L
        var tight = 0L
        var cnt = 0L
        var up = 0L
        var cur = 0L
        var valueSum = 0L
        modulus = 1000000007L
        hi = (n + k)
        lo = (math.max(1L, (n - k)) - 1L)
        weight = 1L
        while (((weight * 2L) <= hi)) {
            weight = (weight * 2L)
        }
        ans = 0L
        side = 0L
        while ((side < 2L)) {
            bound = hi
            if ((side == 1L)) {
                bound = lo
            }
            ct0 = 0L
            ct1 = 1L
            sum0 = 0L
            sum1 = 0L
            w = weight
            while ((w > 0L)) {
                bn = ((n / w) % 2L)
                bv = ((bound / w) % 2L)
                nct0 = 0L
                nct1 = 0L
                nsum0 = 0L
                nsum1 = 0L
                tight = 0L
                while ((tight < 2L)) {
                    cnt = ct0
                    total = sum0
                    up = 1L
                    if ((tight == 1L)) {
                        cnt = ct1
                        total = sum1
                        up = bv
                    }
                    cur = 0L
                    while ((cur <= up)) {
                        if (((cur == 0L) || (bn == 0L))) {
                            valueSum = ((total + ((cnt * ((cur * w) % modulus)) % modulus)) % modulus)
                            if (((tight == 1L) && (cur == up))) {
                                nct1 = ((nct1 + cnt) % modulus)
                                nsum1 = ((nsum1 + valueSum) % modulus)
                            } else {
                                nct0 = ((nct0 + cnt) % modulus)
                                nsum0 = ((nsum0 + valueSum) % modulus)
                            }
                        }
                        cur = (cur + 1L)
                    }
                    tight = (tight + 1L)
                }
                ct0 = nct0
                ct1 = nct1
                sum0 = nsum0
                sum1 = nsum1
                w = (w / 2L)
            }
            total = ((sum0 + sum1) % modulus)
            if ((side == 0L)) {
                ans = total
            } else {
                ans = (((ans - total) + modulus) % modulus)
            }
            side = (side + 1L)
        }
        return (ans).toInt
    }
}
