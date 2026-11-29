public class Solution {
    public long MaxRevenue(int[] positions, int[] revenue, int gap, long boost) {
        long n = 0;
        long i = 0;
        long width = 0;
        long ans = 0;
        long base = 0;
        long lo = 0;
        long hi = 0;
        long left = 0;
        long mid = 0;
        long endIndex = 0;
        long j = 0;
        long k = 0;
        long[] x = null;
        long[] a = null;
        long[] sx = null;
        long[] sa = null;
        long[] pre = null;
        long[] suf = null;
        n = positions.Length;
        x = new long[(int)(n)];
        System.Array.Fill(x, 0L);
        a = new long[(int)(n)];
        System.Array.Fill(a, 0L);
        i = 0L;
        while ((i < n)) {
            x[(int)(i)] = positions[(int)(i)];
            a[(int)(i)] = revenue[(int)(i)];
            i = (i + 1L);
        }
        sx = new long[(int)(n)];
        System.Array.Fill(sx, 0L);
        sa = new long[(int)(n)];
        System.Array.Fill(sa, 0L);
        width = 1L;
        while ((width < n)) {
            base = 0L;
            while ((base < n)) {
                mid = System.Math.Min(n, (base + width));
                endIndex = System.Math.Min(n, (base + (2L * width)));
                i = base;
                j = mid;
                k = base;
                while ((k < endIndex)) {
                    if (((j >= endIndex) || ((i < mid) && (x[(int)(i)] <= x[(int)(j)])))) {
                        sx[(int)(k)] = x[(int)(i)];
                        sa[(int)(k)] = a[(int)(i)];
                        i = (i + 1L);
                    } else {
                        sx[(int)(k)] = x[(int)(j)];
                        sa[(int)(k)] = a[(int)(j)];
                        j = (j + 1L);
                    }
                    k = (k + 1L);
                }
                base = (base + (2L * width));
            }
            i = 0L;
            while ((i < n)) {
                x[(int)(i)] = sx[(int)(i)];
                a[(int)(i)] = sa[(int)(i)];
                i = (i + 1L);
            }
            width = (width * 2L);
        }
        pre = new long[(int)((n + 1L))];
        System.Array.Fill(pre, 0L);
        suf = new long[(int)((n + 1L))];
        System.Array.Fill(suf, 0L);
        i = 0L;
        while ((i < n)) {
            lo = 0L;
            hi = i;
            while ((lo < hi)) {
                mid = ((lo + hi) / 2L);
                if ((x[(int)(mid)] <= (x[(int)(i)] - gap))) {
                    lo = (mid + 1L);
                } else {
                    hi = mid;
                }
            }
            pre[(int)((i + 1L))] = System.Math.Max(pre[(int)(i)], (a[(int)(i)] + pre[(int)(lo)]));
            i = (i + 1L);
        }
        i = (n - 1L);
        while ((i >= 0L)) {
            lo = (i + 1L);
            hi = n;
            while ((lo < hi)) {
                mid = ((lo + hi) / 2L);
                if ((x[(int)(mid)] < (x[(int)(i)] + gap))) {
                    lo = (mid + 1L);
                } else {
                    hi = mid;
                }
            }
            suf[(int)(i)] = System.Math.Max(suf[(int)((i + 1L))], (a[(int)(i)] + suf[(int)(lo)]));
            i = (i - 1L);
        }
        ans = pre[(int)(n)];
        i = 0L;
        while ((i < n)) {
            lo = 0L;
            hi = i;
            while ((lo < hi)) {
                mid = ((lo + hi) / 2L);
                if ((x[(int)(mid)] <= (x[(int)(i)] - (2L * gap)))) {
                    lo = (mid + 1L);
                } else {
                    hi = mid;
                }
            }
            left = lo;
            lo = (i + 1L);
            hi = n;
            while ((lo < hi)) {
                mid = ((lo + hi) / 2L);
                if ((x[(int)(mid)] < (x[(int)(i)] + (2L * gap)))) {
                    lo = (mid + 1L);
                } else {
                    hi = mid;
                }
            }
            ans = System.Math.Max(ans, ((pre[(int)(left)] + (a[(int)(i)] * boost)) + suf[(int)(lo)]));
            i = (i + 1L);
        }
        return ans;
    }
}
