public class Solution {
    public bool IsPalindromic(string s) {
        for (int i=0; i<s.Length; i++)
            for (int b=0; b<8; b++)
                if (((s[i] >> b)&1) != ((s[s.Length-1-i] >> (7-b))&1)) return false;
        return true;
    }
}
