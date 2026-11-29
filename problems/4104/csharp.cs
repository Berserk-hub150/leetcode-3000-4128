public class Solution {
    public long CountValidSubstrings(string s) {
        long a = 0;
        long b = 0;
        long c = 0;
        long ans = 0;
        long i = 0;
        long x = 0;
        a = (-1L);
        b = (-1L);
        c = (-1L);
        ans = 0L;
        i = 0L;
        while ((i < s.Length)) {
            x = s[(int)(i)];
            if ((x == 97L)) {
                a = i;
            } else {
                if ((x == 98L)) {
                    b = a;
                } else {
                    if ((x == 99L)) {
                        c = b;
                    }
                }
            }
            ans = ((ans + i) - c);
            i = (i + 1L);
        }
        return ans;
    }
}
