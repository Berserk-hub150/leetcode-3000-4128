object Solution {
    def minBishopMoves(source: Array[Int], target: Array[Int]): Int = {
        val dr = source(0) - target(0)
        val dc = source(1) - target(1)
        if ((dr + dc) % 2 != 0) -1
        else if (math.abs(dr) == math.abs(dc)) 1
        else 2
    }
}
