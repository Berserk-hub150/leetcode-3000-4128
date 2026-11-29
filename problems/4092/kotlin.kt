class Solution {
    fun calculateScore(a: Int, b: Int): Int {
        val x = Integer.bitCount(a)
        val y = Integer.bitCount(b)
        return if (x >= y) x*y else y/x
    }
}
