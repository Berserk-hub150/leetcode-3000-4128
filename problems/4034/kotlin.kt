class Solution {
    fun minBishopMoves(source: IntArray, target: IntArray): Int {
        val dr = source[0] - target[0]
        val dc = source[1] - target[1]
        if ((dr + dc) % 2 != 0) return -1
        if (kotlin.math.abs(dr) == kotlin.math.abs(dc)) return 1
        return 2
    }
}
