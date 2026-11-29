object Solution {
    def aggregateTimeSeries(series1: Array[Array[Int]], series2: Array[Array[Int]]): List[List[Int]] = {
        val result = scala.collection.mutable.ListBuffer[List[Int]]()
        var i = 0
        var j = 0
        while (i < series1.length && j < series2.length) {
            val a = series1(i)(0)
            val b = series2(j)(0)
            result += List(math.min(a, b), series1(i)(1) + series2(j)(1))
            if (a <= b) i += 1
            if (b <= a) j += 1
        }
        while (i < series1.length) { result += series1(i).toList; i += 1 }
        while (j < series2.length) { result += series2(j).toList; j += 1 }
        result.toList
    }
}
