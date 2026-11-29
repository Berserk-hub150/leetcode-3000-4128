public class Solution {
    public int SumOfGoodIntegers(long n, long k) {
        long modulus = 0;
        long hi = 0;
        long lo = 0;
        long weight = 0;
        long ans = 0;
        long side = 0;
        long bound = 0;
        long ct0 = 0;
        long ct1 = 0;
        long sum0 = 0;
        long sum1 = 0;
        long w = 0;
        long total = 0;
        long bn = 0;
        long bv = 0;
        long nct0 = 0;
        long nct1 = 0;
        long nsum0 = 0;
        long nsum1 = 0;
        long tight = 0;
        long cnt = 0;
        long up = 0;
        long cur = 0;
        long val = 0;
        modulus = 1000000007L;
        hi = (n + k);
        lo = (System.Math.Max(1L, (n - k)) - 1L);
        weight = 1L;
        while (((weight * 2L) <= hi)) {
            weight = (weight * 2L);
        }
        ans = 0L;
        side = 0L;
        while ((side < 2L)) {
            bound = hi;
            if ((side == 1L)) {
                bound = lo;
            }
            ct0 = 0L;
            ct1 = 1L;
            sum0 = 0L;
            sum1 = 0L;
            w = weight;
            while ((w > 0L)) {
                bn = ((n / w) % 2L);
                bv = ((bound / w) % 2L);
                nct0 = 0L;
                nct1 = 0L;
                nsum0 = 0L;
                nsum1 = 0L;
                tight = 0L;
                while ((tight < 2L)) {
                    cnt = ct0;
                    total = sum0;
                    up = 1L;
                    if ((tight == 1L)) {
                        cnt = ct1;
                        total = sum1;
                        up = bv;
                    }
                    cur = 0L;
                    while ((cur <= up)) {
                        if (((cur == 0L) || (bn == 0L))) {
                            val = ((total + ((cnt * ((cur * w) % modulus)) % modulus)) % modulus);
                            if (((tight == 1L) && (cur == up))) {
                                nct1 = ((nct1 + cnt) % modulus);
                                nsum1 = ((nsum1 + val) % modulus);
                            } else {
                                nct0 = ((nct0 + cnt) % modulus);
                                nsum0 = ((nsum0 + val) % modulus);
                            }
                        }
                        cur = (cur + 1L);
                    }
                    tight = (tight + 1L);
                }
                ct0 = nct0;
                ct1 = nct1;
                sum0 = nsum0;
                sum1 = nsum1;
                w = (w / 2L);
            }
            total = ((sum0 + sum1) % modulus);
            if ((side == 0L)) {
                ans = total;
            } else {
                ans = (((ans - total) + modulus) % modulus);
            }
            side = (side + 1L);
        }
        return (int)(ans);
    }
}
