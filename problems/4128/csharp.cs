public class Solution {
    public long[] RangeWeightedSum(int[] nums, int[][] queries) {
        long n = 0;
        long i = 0;
        long count = 0;
        long q = 0;
        long j = 0;
        long d = 0;
        long wd = 0;
        long op = 0;
        long l = 0;
        long r = 0;
        long p = 0;
        long total = 0;
        long[] a = null;
        long[] s = null;
        long[] w = null;
        long[] out = null;
        n = nums.Length;
        a = new long[(int)(n)];
        System.Array.Fill(a, 0L);
        s = new long[(int)((n + 1L))];
        System.Array.Fill(s, 0L);
        w = new long[(int)((n + 1L))];
        System.Array.Fill(w, 0L);
        i = 0L;
        while ((i < n)) {
            a[(int)(i)] = nums[(int)(i)];
            j = (i + 1L);
            d = a[(int)(i)];
            wd = (j * d);
            while ((j <= n)) {
                s[(int)(j)] = (s[(int)(j)] + d);
                w[(int)(j)] = (w[(int)(j)] + wd);
                j = (j + (j & (-j)));
            }
            i = (i + 1L);
        }
        out = new long[(int)(queries.Length)];
        System.Array.Fill(out, 0L);
        count = 0L;
        q = 0L;
        while ((q < queries.Length)) {
            op = queries[(int)(q)][(int)(0L)];
            l = queries[(int)(q)][(int)(1L)];
            r = queries[(int)(q)][(int)(2L)];
            if ((op == 1L)) {
                d = (r - a[(int)(l)]);
                a[(int)(l)] = r;
                j = (l + 1L);
                wd = (j * d);
                while ((j <= n)) {
                    s[(int)(j)] = (s[(int)(j)] + d);
                    w[(int)(j)] = (w[(int)(j)] + wd);
                    j = (j + (j & (-j)));
                }
            } else {
                p = 0L;
                total = 0L;
                j = (r + 1L);
                while ((j > 0L)) {
                    p = (p + s[(int)(j)]);
                    total = (total + w[(int)(j)]);
                    j = (j - (j & (-j)));
                }
                j = l;
                while ((j > 0L)) {
                    p = (p - s[(int)(j)]);
                    total = (total - w[(int)(j)]);
                    j = (j - (j & (-j)));
                }
                out[(int)(count)] = (total - (l * p));
                count = (count + 1L);
            }
            q = (q + 1L);
        }
        long[] result = new long[(int)count];
        for (int iResult=0; iResult<count; ++iResult) result[iResult] = out[iResult];
        return result;
    }
}
