public class Solution {
    public int MaxScore(int[] parent, int[] op, int[] score) {
        long n = 0;
        long i = 0;
        long endIndex = 0;
        long p = 0;
        long u = 0;
        long v = 0;
        long tot = 0;
        long mn = 0;
        long[] head = null;
        long[] nextEdge = null;
        long[] order = null;
        long[] dp = null;
        n = parent.Length;
        head = new long[(int)(n)];
        System.Array.Fill(head, (-1L));
        nextEdge = new long[(int)(n)];
        System.Array.Fill(nextEdge, (-1L));
        i = 1L;
        while ((i < n)) {
            p = parent[(int)(i)];
            nextEdge[(int)(i)] = head[(int)(p)];
            head[(int)(p)] = i;
            i = (i + 1L);
        }
        order = new long[(int)(n)];
        System.Array.Fill(order, 0L);
        endIndex = 1L;
        i = 0L;
        while ((i < endIndex)) {
            u = order[(int)(i)];
            v = head[(int)(u)];
            while ((v >= 0L)) {
                order[(int)(endIndex)] = v;
                endIndex = (endIndex + 1L);
                v = nextEdge[(int)(v)];
            }
            i = (i + 1L);
        }
        dp = new long[(int)(n)];
        System.Array.Fill(dp, 0L);
        i = (n - 1L);
        while ((i >= 0L)) {
            u = order[(int)(i)];
            tot = score[(int)(u)];
            v = head[(int)(u)];
            mn = 9000000000000000L;
            while ((v >= 0L)) {
                tot = (tot + dp[(int)(v)]);
                mn = System.Math.Min(mn, dp[(int)(v)]);
                v = nextEdge[(int)(v)];
            }
            if ((head[(int)(u)] >= 0L)) {
                if ((op[(int)(u)] == 0L)) {
                    mn = System.Math.Min(0L, mn);
                }
                tot = (tot - mn);
            }
            dp[(int)(u)] = tot;
            i = (i - 1L);
        }
        return (int)(dp[(int)(0L)]);
    }
}
