impl Solution {
    pub fn count_valid_substrings(s: String) -> i64 {
        let mut ans: i64 = 0;
        let mut last: i64 = 0;
        let mut i: i64 = 0;
        ans = 0i64;
        last = (-1i64);
        i = 0i64;
        while (i < (s.len() as i64)) {
            if ((i >= 2i64) && ((s.as_bytes()[((i - 2i64)) as usize] as i64) == 97i64) && ((s.as_bytes()[((i - 1i64)) as usize] as i64) == 98i64) && ((s.as_bytes()[(i) as usize] as i64) == 99i64)) {
                last = (i - 2i64);
            }
            ans = ((ans + i) - last);
            i = (i + 1i64);
        }
        return ans;
    }
}
