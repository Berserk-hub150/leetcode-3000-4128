public class Solution {
    public long CountConsistent(int[] nums) {
        long n = 0;
        long top = 0;
        long i = 0;
        long ans = 0;
        long x = 0;
        long right = 0;
        long[] left = null;
        long[] st = null;
        n = nums.Length;
        left = new long[(int)(n)];
        System.Array.Fill(left, (-1L));
        st = new long[(int)(n)];
        System.Array.Fill(st, 0L);
        top = 0L;
        i = 0L;
        while ((i < n)) {
            x = nums[(int)(i)];
            while (((top > 0L) && ((nums[(int)(st[(int)((top - 1L))])] & x) == x))) {
                top = (top - 1L);
            }
            if ((top > 0L)) {
                left[(int)(i)] = st[(int)((top - 1L))];
            }
            st[(int)(top)] = i;
            top = (top + 1L);
            i = (i + 1L);
        }
        top = 0L;
        ans = 0L;
        i = (n - 1L);
        while ((i >= 0L)) {
            x = nums[(int)(i)];
            while (((top > 0L) && (nums[(int)(st[(int)((top - 1L))])] != x) && ((nums[(int)(st[(int)((top - 1L))])] & x) == x))) {
                top = (top - 1L);
            }
            right = n;
            if ((top > 0L)) {
                right = st[(int)((top - 1L))];
            }
            ans = (ans + ((i - left[(int)(i)]) * (right - i)));
            st[(int)(top)] = i;
            top = (top + 1L);
            i = (i - 1L);
        }
        return ans;
    }
}
