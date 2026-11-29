impl Solution {
    pub fn count_valid_prefixes(s: String) -> i32 {
        let (mut b, mut ans) = (0i32, 0);
        for c in s.bytes() {
            b += if c == b'1' { 1 } else { -1 };
            if b.abs() <= 1 { ans += 1; }
        }
        ans
    }
}
