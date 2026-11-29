class Solution {
    fun minRange(a: Int, b: Int, c: Int): Int {
        var lo = 0L
        var hi = 0L
        var mid = 0L
        lo = minOf(a.toLong(), minOf(b.toLong(), c.toLong()))
        hi = maxOf(a.toLong(), maxOf(b.toLong(), c.toLong()))
        mid = ((((a.toLong() + b.toLong()) + c.toLong()) - lo) - hi)
        return (minOf((hi - lo), mid)).toInt()
    }
}
