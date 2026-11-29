class Solution {
    fun aggregateTimeSeries(series1: Array<IntArray>, series2: Array<IntArray>): List<List<Int>> {
        val result = mutableListOf<List<Int>>()
        var i = 0
        var j = 0
        while (i < series1.size && j < series2.size) {
            val a = series1[i][0]
            val b = series2[j][0]
            result.add(listOf(minOf(a, b), series1[i][1] + series2[j][1]))
            if (a <= b) i++
            if (b <= a) j++
        }
        while (i < series1.size) result.add(series1[i++].toList())
        while (j < series2.size) result.add(series2[j++].toList())
        return result
    }
}
