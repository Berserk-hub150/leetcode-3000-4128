impl Solution {
    pub fn min_operations(nums: Vec<i32>, locked: Vec<i32>, k: i32) -> i32 {
        let mut n: i64 = 0;
        let mut inv: i64 = 0;
        let mut i: i64 = 0;
        let mut cnt: i64 = 0;
        let mut mx: i64 = 0;
        let mut start: i64 = 0;
        let mut x: i64 = 0;
        let mut j: i64 = 0;
        let mut bit: Vec<i64> = Vec::new();
        n = (nums.len() as i64);
        bit = vec![0i64; ((n + 1i64)) as usize];
        inv = 0i64;
        i = (n - 1i64);
        while (i >= 0i64) {
            x = ((nums[(i) as usize] as i64) - 1i64);
            while (x > 0i64) {
                inv = (inv + bit[(x) as usize]);
                x = (x - (x & (-x)));
            }
            x = (nums[(i) as usize] as i64);
            while (x <= n) {
                bit[(x) as usize] = (bit[(x) as usize] + 1i64);
                x = (x + (x & (-x)));
            }
            i = (i - 1i64);
        }
        cnt = 0i64;
        mx = 0i64;
        start = 0i64;
        i = 0i64;
        while (i < n) {
            mx = std::cmp::max(mx, (nums[(i) as usize] as i64));
            if (mx == (i + 1i64)) {
                if (i > start) {
                    j = start;
                    while (j <= i) {
                        cnt = (cnt + (locked[(j) as usize] as i64));
                        j = (j + 1i64);
                    }
                }
                start = (i + 1i64);
            }
            i = (i + 1i64);
        }
        if (cnt > (k as i64)) {
            return ((-1i64)) as i32;
        }
        return ((cnt + inv)) as i32;
    }
}
