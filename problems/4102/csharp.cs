public class Solution {
    public long CountValidSubstrings(string s) {
        long ans = 0;
        long last = 0;
        long i = 0;
        ans = 0L;
        last = (-1L);
        i = 0L;
        while ((i < s.Length)) {
            if (((i >= 2L) && (s[(int)((i - 2L))] == 97L) && (s[(int)((i - 1L))] == 98L) && (s[(int)(i)] == 99L))) {
                last = (i - 2L);
            }
            ans = ((ans + i) - last);
            i = (i + 1L);
        }
        return ans;
    }
}
