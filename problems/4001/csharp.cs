public class Solution {
    public System.Collections.Generic.IList<System.Collections.Generic.IList<int>> AggregateTimeSeries(int[][] series1, int[][] series2) {
        var result = new System.Collections.Generic.List<System.Collections.Generic.IList<int>>();
        int i = 0, j = 0;
        while (i < series1.Length && j < series2.Length) {
            int a = series1[i][0], b = series2[j][0];
            result.Add(new int[] {System.Math.Min(a, b), series1[i][1] + series2[j][1]});
            if (a <= b) i++;
            if (b <= a) j++;
        }
        while (i < series1.Length) result.Add(series1[i++]);
        while (j < series2.Length) result.Add(series2[j++]);
        return result;
    }
}
