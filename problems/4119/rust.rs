impl Solution {
    pub fn min_set_bits(nums: Vec<i32>, k: i32) -> i32 {
        let mut bits: i64 = 0;
        let mut mx: i64 = 0;
        let mut i: i64 = 0;
        let mut size: i64 = 0;
        let mut b: i64 = 0;
        let mut ans: i64 = 0;
        let mut y: i64 = 0;
        let mut x: i64 = 0;
        let mut mask: i64 = 0;
        let mut step: i64 = 0;
        let mut base: i64 = 0;
        let mut c: i64 = 0;
        let mut counts: Vec<i64> = Vec::new();
        let mut bad: Vec<i64> = Vec::new();
        bits = 1i64;
        mx = 0i64;
        i = 0i64;
        while (i < (nums.len() as i64)) {
            mx = std::cmp::max(mx, (nums[(i) as usize] as i64));
            i = (i + 1i64);
        }
        while ((1i64 << bits) <= mx) {
            bits = (bits + 1i64);
        }
        size = (1i64 << bits);
        counts = vec![0i64; (bits) as usize];
        bad = vec![0i64; (size) as usize];
        i = 0i64;
        while (i < (nums.len() as i64)) {
            x = (nums[(i) as usize] as i64);
            b = 0i64;
            mask = 0i64;
            while (b < bits) {
                counts[(b) as usize] = (counts[(b) as usize] + ((x >> b) & 1i64));
                if (i >= (k as i64)) {
                    counts[(b) as usize] = (counts[(b) as usize] - (((nums[((i - (k as i64))) as usize] as i64) >> b) & 1i64));
                }
                if (counts[(b) as usize] == (k as i64)) {
                    mask = (mask | (1i64 << b));
                }
                b = (b + 1i64);
            }
            if (i >= ((k as i64) - 1i64)) {
                if (mask == 0i64) {
                    return ((-1i64)) as i32;
                }
                bad[(mask) as usize] = 1i64;
            }
            i = (i + 1i64);
        }
        b = 0i64;
        while (b < bits) {
            step = (1i64 << b);
            base = 0i64;
            while (base < size) {
                i = base;
                while (i < (base + step)) {
                    bad[((i + step)) as usize] = (bad[((i + step)) as usize] | bad[(i) as usize]);
                    i = (i + 1i64);
                }
                base = (base + (2i64 * step));
            }
            b = (b + 1i64);
        }
        ans = bits;
        y = 1i64;
        while (y < size) {
            if (bad[(((size - 1i64) ^ y)) as usize] == 0i64) {
                c = 0i64;
                x = y;
                while (x > 0i64) {
                    x = (x & (x - 1i64));
                    c = (c + 1i64);
                }
                ans = std::cmp::min(ans, c);
            }
            y = (y + 1i64);
        }
        return (ans) as i32;
    }
}
