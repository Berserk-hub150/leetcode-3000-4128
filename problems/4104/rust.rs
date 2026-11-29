impl Solution {
    pub fn count_valid_substrings(s: String) -> i64 {
        let mut a: i64 = 0;
        let mut b: i64 = 0;
        let mut c: i64 = 0;
        let mut ans: i64 = 0;
        let mut i: i64 = 0;
        let mut x: i64 = 0;
        a = (-1i64);
        b = (-1i64);
        c = (-1i64);
        ans = 0i64;
        i = 0i64;
        while (i < (s.len() as i64)) {
            x = (s.as_bytes()[(i) as usize] as i64);
            if (x == 97i64) {
                a = i;
            } else {
                if (x == 98i64) {
                    b = a;
                } else {
                    if (x == 99i64) {
                        c = b;
                    }
                }
            }
            ans = ((ans + i) - c);
            i = (i + 1i64);
        }
        return ans;
    }
}
