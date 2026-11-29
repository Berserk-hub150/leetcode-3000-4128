impl Solution {
    pub fn count_valid_strings(n: i32, k: i32) -> i32 {
        let mut modulus: i64 = 0;
        let mut first: i64 = 0;
        let mut ans: i64 = 0;
        let mut side: i64 = 0;
        let mut a: i64 = 0;
        let mut exp: i64 = 0;
        modulus = 1000000007i64;
        first = std::cmp::min((n as i64), (k as i64));
        ans = 1i64;
        side = 0i64;
        while (side < 2i64) {
            a = 26i64;
            exp = first;
            if (side == 1i64) {
                a = 25i64;
                exp = ((n as i64) - first);
            }
            while (exp > 0i64) {
                if ((exp % 2i64) == 1i64) {
                    ans = ((ans * a) % modulus);
                }
                a = ((a * a) % modulus);
                exp = (exp / 2i64);
            }
            side = (side + 1i64);
        }
        return (ans) as i32;
    }
}
