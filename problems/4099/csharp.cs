public class Solution {
    public int MinOperations(int[] nums, int[] locked, int k) {
        long n = 0;
        long inv = 0;
        long i = 0;
        long cnt = 0;
        long mx = 0;
        long start = 0;
        long x = 0;
        long j = 0;
        long[] bit = null;
        n = nums.Length;
        bit = new long[(int)((n + 1L))];
        System.Array.Fill(bit, 0L);
        inv = 0L;
        i = (n - 1L);
        while ((i >= 0L)) {
            x = (nums[(int)(i)] - 1L);
            while ((x > 0L)) {
                inv = (inv + bit[(int)(x)]);
                x = (x - (x & (-x)));
            }
            x = nums[(int)(i)];
            while ((x <= n)) {
                bit[(int)(x)] = (bit[(int)(x)] + 1L);
                x = (x + (x & (-x)));
            }
            i = (i - 1L);
        }
        cnt = 0L;
        mx = 0L;
        start = 0L;
        i = 0L;
        while ((i < n)) {
            mx = System.Math.Max(mx, nums[(int)(i)]);
            if ((mx == (i + 1L))) {
                if ((i > start)) {
                    j = start;
                    while ((j <= i)) {
                        cnt = (cnt + locked[(int)(j)]);
                        j = (j + 1L);
                    }
                }
                start = (i + 1L);
            }
            i = (i + 1L);
        }
        if ((cnt > k)) {
            return (int)((-1L));
        }
        return (int)((cnt + inv));
    }
}
