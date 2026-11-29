public class Solution {
    public long MinCost(int[] nums) {
        long n = 0;
        long even = 0;
        long odd = 0;
        long i = 0;
        long x = 0;
        long newEven = 0;
        n = nums.Length;
        even = 0L;
        odd = 9000000000000000L;
        i = 1L;
        while (((i + 1L) < n)) {
            x = nums[(int)(i)];
            newEven = System.Math.Min(even, (odd + x));
            odd = System.Math.Min(odd, (even + x));
            even = newEven;
            i = (i + 1L);
        }
        return ((nums[(int)(0L)] + nums[(int)((n - 1L))]) + even);
    }
}
