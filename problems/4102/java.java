class Solution {
    public long countValidSubstrings(String s) {
        long ans = 0;
        long last = 0;
        long i = 0;
        ans = 0L;
        last = (-1L);
        i = 0L;
        while ((i < s.length())) {
            if (((i >= 2L) && (s.charAt((int)((i - 2L))) == 97L) && (s.charAt((int)((i - 1L))) == 98L) && (s.charAt((int)(i)) == 99L))) {
                last = (i - 2L);
            }
            ans = ((ans + i) - last);
            i = (i + 1L);
        }
        return ans;
    }
}
