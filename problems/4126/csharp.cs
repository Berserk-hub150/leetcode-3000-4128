public class Solution {
    public int CountValidStrings(int n, int k) {
        long modulus = 0;
        long first = 0;
        long ans = 0;
        long side = 0;
        long a = 0;
        long exp = 0;
        modulus = 1000000007L;
        first = System.Math.Min(n, k);
        ans = 1L;
        side = 0L;
        while ((side < 2L)) {
            a = 26L;
            exp = first;
            if ((side == 1L)) {
                a = 25L;
                exp = (n - first);
            }
            while ((exp > 0L)) {
                if (((exp % 2L) == 1L)) {
                    ans = ((ans * a) % modulus);
                }
                a = ((a * a) % modulus);
                exp = (exp / 2L);
            }
            side = (side + 1L);
        }
        return (int)(ans);
    }
}
