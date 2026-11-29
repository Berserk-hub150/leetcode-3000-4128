public class Solution {
    public int CountConsistent(int[] nums) {
        long n = 0;
        long ans = 0;
        long i = 0;
        long a = 0;
        long b = 0;
        long j = 0;
        n = nums.Length;
        ans = 0L;
        i = 0L;
        while ((i < n)) {
            a = nums[(int)(i)];
            b = a;
            j = i;
            while ((j < n)) {
                a = (a & nums[(int)(j)]);
                b = System.Math.Min(b, nums[(int)(j)]);
                if ((a == b)) {
                    ans = (ans + 1L);
                }
                j = (j + 1L);
            }
            i = (i + 1L);
        }
        return (int)(ans);
    }
}
