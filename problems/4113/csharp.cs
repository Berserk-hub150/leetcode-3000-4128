public class Solution {
    public long MaxDifference(int[] nums) {
        long n = 0;
        long next1 = 0;
        long next2 = 0;
        long i = 0;
        long x = 0;
        long v = 0;
        long s = 0;
        long t = 0;
        n = nums.Length;
        next1 = 0L;
        next2 = 0L;
        i = (n - 1L);
        while ((i >= 0L)) {
            x = nums[(int)(i)];
            v = (x + next1);
            if (((x % 3L) == 0L)) {
                v = (x - next1);
            }
            if (((i + 1L) < n)) {
                s = (x + nums[(int)((i + 1L))]);
                t = (s + next2);
                if (((s % 3L) == 0L)) {
                    t = (s - next2);
                }
                v = System.Math.Max(v, t);
            }
            next2 = next1;
            next1 = v;
            i = (i - 1L);
        }
        return next1;
    }
}
