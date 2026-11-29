public class Solution {
    private int Bits(int x) {
        int c=0;
        while (x != 0) { x &= x-1; c++; }
        return c;
    }
    public int CalculateScore(int a, int b) {
        int x=Bits(a), y=Bits(b);
        return x >= y ? x*y : y/x;
    }
}
