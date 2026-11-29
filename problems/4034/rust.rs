impl Solution {
    pub fn min_bishop_moves(source: Vec<i32>, target: Vec<i32>) -> i32 {
        let (dr, dc) = (source[0] - target[0], source[1] - target[1]);
        if (dr + dc) % 2 != 0 { return -1; }
        if dr.abs() == dc.abs() { return 1; }
        2
    }
}
