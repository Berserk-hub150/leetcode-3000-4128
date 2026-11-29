impl Solution {
    pub fn calculate_score(a: i32, b: i32) -> i32 {
        let (x,y) = (a.count_ones() as i32, b.count_ones() as i32);
        if x >= y { x*y } else { y/x }
    }
}
