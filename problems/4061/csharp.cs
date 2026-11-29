public class Solution {
    public int MinQueenMoves(int[] source, int[] target) {
        int dr = source[0] - target[0], dc = source[1] - target[1];
        if (dr == 0 && dc == 0) return 0;
        if (dr == 0 || dc == 0 || System.Math.Abs(dr) == System.Math.Abs(dc)) return 1;
        return 2;
    }
}
