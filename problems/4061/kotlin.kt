class Solution {
    fun minQueenMoves(source: IntArray, target: IntArray): Int {
        val dr = source[0] - target[0]
        val dc = source[1] - target[1]
        if (dr == 0 && dc == 0) return 0
        if (dr == 0 || dc == 0 || kotlin.math.abs(dr) == kotlin.math.abs(dc)) return 1
        return 2
    }
}
