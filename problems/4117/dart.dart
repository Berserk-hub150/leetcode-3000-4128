import "dart:math";
class Solution {
    int minRange(int a, int b, int c) {
        int lo = 0;
        int hi = 0;
        int mid = 0;
        lo = min(a, min(b, c));
        hi = max(a, max(b, c));
        mid = ((((a + b) + c) - lo) - hi);
        return min((hi - lo), mid);
    }
}
