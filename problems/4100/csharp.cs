public class Solution {
    public int MinActivationCost(int[][] edges, int[] values) {
        long n = 0;
        long i = 0;
        long ans = 0;
        long x = 0;
        long b = 0;
        long u = 0;
        long v = 0;
        long w = 0;
        long[] p = null;
        long[] best = null;
        n = values.Length;
        p = new long[(int)(n)];
        System.Array.Fill(p, 0L);
        best = new long[(int)(n)];
        System.Array.Fill(best, 9000000000000000L);
        i = 0L;
        while ((i < n)) {
            x = values[(int)(i)];
            b = 0L;
            while ((x > 0L)) {
                x = (x & (x - 1L));
                b = (1L - b);
            }
            p[(int)(i)] = b;
            i = (i + 1L);
        }
        ans = 9000000000000000L;
        i = 0L;
        while ((i < edges.Length)) {
            u = edges[(int)(i)][(int)(0L)];
            v = edges[(int)(i)][(int)(1L)];
            w = edges[(int)(i)][(int)(2L)];
            if ((p[(int)(u)] == p[(int)(v)])) {
                ans = System.Math.Min(ans, w);
            } else {
                if ((p[(int)(u)] > p[(int)(v)])) {
                    u = v;
                }
                ans = System.Math.Min(ans, (best[(int)(u)] + w));
                best[(int)(u)] = System.Math.Min(best[(int)(u)], w);
            }
            i = (i + 1L);
        }
        if ((ans == 9000000000000000L)) {
            return (int)((-1L));
        }
        return (int)(ans);
    }
}
