public class Solution {
    public int MinSetBits(int[] nums, int k) {
        long bits = 0;
        long mx = 0;
        long i = 0;
        long size = 0;
        long b = 0;
        long ans = 0;
        long y = 0;
        long x = 0;
        long mask = 0;
        long step = 0;
        long base = 0;
        long c = 0;
        long[] counts = null;
        long[] bad = null;
        bits = 1L;
        mx = 0L;
        i = 0L;
        while ((i < nums.Length)) {
            mx = System.Math.Max(mx, nums[(int)(i)]);
            i = (i + 1L);
        }
        while (((1L << (int)(bits)) <= mx)) {
            bits = (bits + 1L);
        }
        size = (1L << (int)(bits));
        counts = new long[(int)(bits)];
        System.Array.Fill(counts, 0L);
        bad = new long[(int)(size)];
        System.Array.Fill(bad, 0L);
        i = 0L;
        while ((i < nums.Length)) {
            x = nums[(int)(i)];
            b = 0L;
            mask = 0L;
            while ((b < bits)) {
                counts[(int)(b)] = (counts[(int)(b)] + ((x >> (int)(b)) & 1L));
                if ((i >= k)) {
                    counts[(int)(b)] = (counts[(int)(b)] - ((nums[(int)((i - k))] >> (int)(b)) & 1L));
                }
                if ((counts[(int)(b)] == k)) {
                    mask = (mask | (1L << (int)(b)));
                }
                b = (b + 1L);
            }
            if ((i >= (k - 1L))) {
                if ((mask == 0L)) {
                    return (int)((-1L));
                }
                bad[(int)(mask)] = 1L;
            }
            i = (i + 1L);
        }
        b = 0L;
        while ((b < bits)) {
            step = (1L << (int)(b));
            base = 0L;
            while ((base < size)) {
                i = base;
                while ((i < (base + step))) {
                    bad[(int)((i + step))] = (bad[(int)((i + step))] | bad[(int)(i)]);
                    i = (i + 1L);
                }
                base = (base + (2L * step));
            }
            b = (b + 1L);
        }
        ans = bits;
        y = 1L;
        while ((y < size)) {
            if ((bad[(int)(((size - 1L) ^ y))] == 0L)) {
                c = 0L;
                x = y;
                while ((x > 0L)) {
                    x = (x & (x - 1L));
                    c = (c + 1L);
                }
                ans = System.Math.Min(ans, c);
            }
            y = (y + 1L);
        }
        return (int)(ans);
    }
}
