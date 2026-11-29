public class Solution {
    public int CountValidPrefixes(string s) {
        int b = 0, ans = 0;
        foreach (char c in s) {
            b += c == '1' ? 1 : -1;
            if (System.Math.Abs(b) <= 1) ++ans;
        }
        return ans;
    }
}
