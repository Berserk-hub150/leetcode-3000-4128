class Solution {
    func aggregateTimeSeries(_ series1: [[Int]], _ series2: [[Int]]) -> [[Int]] {
        var i = 0, j = 0
        var result = [[Int]]()
        while i < series1.count && j < series2.count {
            let a = series1[i][0], b = series2[j][0]
            result.append([min(a, b), series1[i][1] + series2[j][1]])
            if a <= b { i += 1 }
            if b <= a { j += 1 }
        }
        result.append(contentsOf: series1[i...])
        result.append(contentsOf: series2[j...])
        return result
    }
}
