impl Solution {
    pub fn repeated_string_match(a: String, b: String, x: i32, y: i32) -> bool {
        let mut n: i64 = 0;
        let mut m: i64 = 0;
        let mut u: i64 = 0;
        let mut v: i64 = 0;
        let mut length: i64 = 0;
        let mut count: i64 = 0;
        let mut i: i64 = 0;
        let mut j: i64 = 0;
        let mut t: i64 = 0;
        let mut f: Vec<i64> = Vec::new();
        n = (a.len() as i64);
        m = (b.len() as i64);
        u = n;
        v = m;
        while (v > 0i64) {
            t = (u % v);
            u = v;
            v = t;
        }
        length = std::cmp::min((m * (y as i64)), ((n + m) - u));
        count = n;
        if (length == ((n + m) - u)) {
            count = u;
        }
        count = std::cmp::min(count, (((n * (x as i64)) - (m * (y as i64))) + 1i64));
        if (count <= 0i64) {
            return false;
        }
        if (length == 0i64) {
            return true;
        }
        f = vec![0i64; (length) as usize];
        i = 1i64;
        j = 0i64;
        while (i < length) {
            while ((j > 0i64) && ((b.as_bytes()[((i % m)) as usize] as i64) != (b.as_bytes()[((j % m)) as usize] as i64))) {
                j = f[((j - 1i64)) as usize];
            }
            if ((b.as_bytes()[((i % m)) as usize] as i64) == (b.as_bytes()[((j % m)) as usize] as i64)) {
                j = (j + 1i64);
            }
            f[(i) as usize] = j;
            i = (i + 1i64);
        }
        j = 0i64;
        i = 0i64;
        while (i < ((length + count) - 1i64)) {
            while ((j > 0i64) && ((a.as_bytes()[((i % n)) as usize] as i64) != (b.as_bytes()[((j % m)) as usize] as i64))) {
                j = f[((j - 1i64)) as usize];
            }
            if ((a.as_bytes()[((i % n)) as usize] as i64) == (b.as_bytes()[((j % m)) as usize] as i64)) {
                j = (j + 1i64);
            }
            if (j == length) {
                return true;
            }
            i = (i + 1i64);
        }
        return false;
    }
}
