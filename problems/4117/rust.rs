impl Solution {
    pub fn min_range(a: i32, b: i32, c: i32) -> i32 {
        let mut lo: i64 = 0;
        let mut hi: i64 = 0;
        let mut mid: i64 = 0;
        lo = std::cmp::min((a as i64), std::cmp::min((b as i64), (c as i64)));
        hi = std::cmp::max((a as i64), std::cmp::max((b as i64), (c as i64)));
        mid = (((((a as i64) + (b as i64)) + (c as i64)) - lo) - hi);
        return (std::cmp::min((hi - lo), mid)) as i32;
    }
}
