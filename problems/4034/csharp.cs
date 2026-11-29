public class Solution {
    public int MinBishopMoves(int[] source, int[] target) {
        int dr = source[0] - target[0], dc = source[1] - target[1];
        if ((dr + dc) % 2 != 0) return -1;
        if (System.Math.Abs(dr) == System.Math.Abs(dc)) return 1;
        return 2;
    }
}
