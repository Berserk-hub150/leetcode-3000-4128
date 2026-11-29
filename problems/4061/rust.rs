impl Solution {
    pub fn min_queen_moves(source: Vec<i32>, target: Vec<i32>) -> i32 {
        let (dr, dc) = (source[0] - target[0], source[1] - target[1]);
        if dr == 0 && dc == 0 { return 0; }
        if dr == 0 || dc == 0 || dr.abs() == dc.abs() { return 1; }
        2
    }
}
