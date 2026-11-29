object Solution {
    def minRange(a: Int, b: Int, c: Int): Int = {
        var lo = 0L
        var hi = 0L
        var mid = 0L
        lo = math.min(a.toLong, math.min(b.toLong, c.toLong))
        hi = math.max(a.toLong, math.max(b.toLong, c.toLong))
        mid = ((((a.toLong + b.toLong) + c.toLong) - lo) - hi)
        return (math.min((hi - lo), mid)).toInt
    }
}
