impl Solution {
    pub fn aggregate_time_series(series1: Vec<Vec<i32>>, series2: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
        let (mut i, mut j) = (0, 0);
        let mut result = Vec::with_capacity(series1.len() + series2.len());
        while i < series1.len() && j < series2.len() {
            let (a, b) = (series1[i][0], series2[j][0]);
            result.push(vec![a.min(b), series1[i][1] + series2[j][1]]);
            if a <= b { i += 1; }
            if b <= a { j += 1; }
        }
        result.extend_from_slice(&series1[i..]);
        result.extend_from_slice(&series2[j..]);
        result
    }
}
