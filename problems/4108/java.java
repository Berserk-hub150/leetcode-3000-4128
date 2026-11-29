class Solution {
    public long minCost(int n, String colors, int[][] edges) {
        long i = 0;
        long endIndex = 0;
        long total = 0;
        long mn = 0;
        long u = 0;
        long v = 0;
        long e = 0;
        long[] head = null;
        long[] to = null;
        long[] nextEdge = null;
        long[] parent = null;
        long[] order = null;
        long[] size = null;
        long[] dp = null;
        head = new long[(int)(n)];
        java.util.Arrays.fill(head, (-1L));
        to = new long[(int)((2L * edges.length))];
        java.util.Arrays.fill(to, 0L);
        nextEdge = new long[(int)((2L * edges.length))];
        java.util.Arrays.fill(nextEdge, 0L);
        i = 0L;
        while ((i < edges.length)) {
            u = edges[(int)(i)][(int)(0L)];
            v = edges[(int)(i)][(int)(1L)];
            to[(int)((2L * i))] = v;
            nextEdge[(int)((2L * i))] = head[(int)(u)];
            head[(int)(u)] = (2L * i);
            to[(int)(((2L * i) + 1L))] = u;
            nextEdge[(int)(((2L * i) + 1L))] = head[(int)(v)];
            head[(int)(v)] = ((2L * i) + 1L);
            i = (i + 1L);
        }
        parent = new long[(int)(n)];
        java.util.Arrays.fill(parent, (-2L));
        order = new long[(int)(n)];
        java.util.Arrays.fill(order, 0L);
        parent[(int)(0L)] = (-1L);
        endIndex = 1L;
        i = 0L;
        while ((i < endIndex)) {
            u = order[(int)(i)];
            e = head[(int)(u)];
            while ((e >= 0L)) {
                v = to[(int)(e)];
                if ((parent[(int)(v)] == (-2L))) {
                    parent[(int)(v)] = u;
                    order[(int)(endIndex)] = v;
                    endIndex = (endIndex + 1L);
                }
                e = nextEdge[(int)(e)];
            }
            i = (i + 1L);
        }
        size = new long[(int)(n)];
        java.util.Arrays.fill(size, 1L);
        dp = new long[(int)(n)];
        java.util.Arrays.fill(dp, 0L);
        total = 0L;
        mn = 0L;
        i = (n - 1L);
        while ((i >= 0L)) {
            u = order[(int)(i)];
            e = head[(int)(u)];
            while ((e >= 0L)) {
                v = to[(int)(e)];
                if ((parent[(int)(v)] == u)) {
                    size[(int)(u)] = (size[(int)(u)] + size[(int)(v)]);
                    dp[(int)(u)] = (dp[(int)(u)] + Math.min(0L, dp[(int)(v)]));
                }
                e = nextEdge[(int)(e)];
            }
            if ((colors.charAt((int)(u)) == 82L)) {
                total = (total + size[(int)(u)]);
                dp[(int)(u)] = (dp[(int)(u)] - size[(int)(u)]);
            } else {
                dp[(int)(u)] = (dp[(int)(u)] + size[(int)(u)]);
            }
            mn = Math.min(mn, dp[(int)(u)]);
            i = (i - 1L);
        }
        return (total + mn);
    }
}
