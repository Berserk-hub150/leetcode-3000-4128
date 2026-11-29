public class Solution {
    public int MinRange(int a, int b, int c) {
        long lo = 0;
        long hi = 0;
        long mid = 0;
        lo = System.Math.Min(a, System.Math.Min(b, c));
        hi = System.Math.Max(a, System.Math.Max(b, c));
        mid = ((((a + b) + c) - lo) - hi);
        return (int)(System.Math.Min((hi - lo), mid));
    }
}
