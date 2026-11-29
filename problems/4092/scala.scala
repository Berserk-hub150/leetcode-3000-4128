object Solution {
    def calculateScore(a: Int, b: Int): Int = {
        val x = Integer.bitCount(a)
        val y = Integer.bitCount(b)
        if (x >= y) x*y else y/x
    }
}
