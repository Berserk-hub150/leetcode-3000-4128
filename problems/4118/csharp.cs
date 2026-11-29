public class Solution {
    public int MinOperations(int[] nums) {
        long n = 0;
        long side = 0;
        long ans = 0;
        long i = 0;
        long top = 0;
        long cost = 0;
        long j = 0;
        long v = 0;
        long x = 0;
        long t = 0;
        long last = 0;
        long pos = 0;
        long child = 0;
        long par = 0;
        long[] lc = null;
        long[] lh = null;
        long[] rc = null;
        long[] rh = null;
        long[] heap = null;
        n = nums.Length;
        if ((n < 3L)) {
            return (int)((-1L));
        }
        lc = new long[(int)(n)];
        System.Array.Fill(lc, 0L);
        lh = new long[(int)(n)];
        System.Array.Fill(lh, 0L);
        rc = new long[(int)(n)];
        System.Array.Fill(rc, 0L);
        rh = new long[(int)(n)];
        System.Array.Fill(rh, 0L);
        heap = new long[(int)(((2L * n) + 2L))];
        System.Array.Fill(heap, 0L);
        side = 0L;
        while ((side < 2L)) {
            top = 0L;
            cost = 0L;
            i = 0L;
            while ((i < n)) {
                j = i;
                if ((side == 1L)) {
                    j = ((n - 1L) - i);
                }
                v = (nums[(int)(j)] - i);
                x = System.Math.Max(1L, v);
                cost = ((cost + x) - v);
                t = 0L;
                while ((t < 2L)) {
                    pos = top;
                    top = (top + 1L);
                    while ((pos > 0L)) {
                        par = ((pos - 1L) / 2L);
                        if ((heap[(int)(par)] >= x)) {
                            break;
                        }
                        heap[(int)(pos)] = heap[(int)(par)];
                        pos = par;
                    }
                    heap[(int)(pos)] = x;
                    t = (t + 1L);
                }
                cost = ((cost + heap[(int)(0L)]) - x);
                top = (top - 1L);
                last = heap[(int)(top)];
                pos = 0L;
                while ((((2L * pos) + 1L) < top)) {
                    child = ((2L * pos) + 1L);
                    if ((((child + 1L) < top) && (heap[(int)((child + 1L))] > heap[(int)(child)]))) {
                        child = (child + 1L);
                    }
                    if ((heap[(int)(child)] <= last)) {
                        break;
                    }
                    heap[(int)(pos)] = heap[(int)(child)];
                    pos = child;
                }
                heap[(int)(pos)] = last;
                if ((side == 0L)) {
                    lc[(int)(j)] = cost;
                    lh[(int)(j)] = (heap[(int)(0L)] + i);
                } else {
                    rc[(int)(j)] = cost;
                    rh[(int)(j)] = (heap[(int)(0L)] + i);
                }
                i = (i + 1L);
            }
            side = (side + 1L);
        }
        ans = 9000000000000000L;
        i = 1L;
        while (((i + 1L) < n)) {
            ans = System.Math.Min(ans, ((lc[(int)((i - 1L))] + rc[(int)((i + 1L))]) + System.Math.Max(0L, ((System.Math.Max(lh[(int)((i - 1L))], rh[(int)((i + 1L))]) + 1L) - nums[(int)(i)]))));
            i = (i + 1L);
        }
        return (int)(ans);
    }
}
