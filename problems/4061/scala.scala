object Solution {
    def minQueenMoves(source: Array[Int], target: Array[Int]): Int = {
        val dr = source(0) - target(0)
        val dc = source(1) - target(1)
        if (dr == 0 && dc == 0) 0
        else if (dr == 0 || dc == 0 || math.abs(dr) == math.abs(dc)) 1
        else 2
    }
}
