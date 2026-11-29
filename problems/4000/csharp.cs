public class Solution {
    public int LargestInteger(int n, int s) {
        if (s > n * 9) return -1;
        int result = 0;
        for (int i = 0; i < n; i++) {
            int digit = System.Math.Min(s, 9);
            result = result * 10 + digit;
            s -= digit;
        }
        return result;
    }
}
