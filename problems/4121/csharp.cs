public class Solution {
    public long MinCost(int[] nums) {
        long n = 0;
        long ans = 0;
        long l = 0;
        long r = 0;
        long x = 0;
        n = nums.Length;
        ans = 9000000000000000L;
        l = 0L;
        r = 0L;
        while ((r < n)) {
            x = nums[(int)(r)];
            if (((r == (n - 1L)) || (x != nums[(int)((r + 1L))]))) {
                if (((r > 0L) && (l < (n - 1L)))) {
                    ans = System.Math.Min(ans, ((((l + n) - r) - 1L) * x));
                }
                l = (r + 1L);
            }
            r = (r + 1L);
        }
        return ans;
    }
}
