impl Solution {
    pub fn largest_integer(n: i32, s: i32) -> i32 {
        if s > 9 * n { return -1; }
        let mut remaining = s;
        (0..n).fold(0, |acc, _| {
            let digit = remaining.min(9);
            remaining -= digit;
            acc * 10 + digit
        })
    }
}
