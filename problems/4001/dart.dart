class Solution {
  List<List<int>> aggregateTimeSeries(List<List<int>> series1, List<List<int>> series2) {
    int i = 0, j = 0;
    final result = <List<int>>[];
    while (i < series1.length && j < series2.length) {
      final a = series1[i][0], b = series2[j][0];
      result.add([a < b ? a : b, series1[i][1] + series2[j][1]]);
      if (a <= b) ++i;
      if (b <= a) ++j;
    }
    result.addAll(series1.skip(i));
    result.addAll(series2.skip(j));
    return result;
  }
}
