impl Solution {
    pub fn range_weighted_sum(nums: Vec<i32>, queries: Vec<Vec<i32>>) -> Vec<i64> {
        let mut n: i64 = 0;
        let mut i: i64 = 0;
        let mut count: i64 = 0;
        let mut q: i64 = 0;
        let mut j: i64 = 0;
        let mut d: i64 = 0;
        let mut wd: i64 = 0;
        let mut op: i64 = 0;
        let mut l: i64 = 0;
        let mut r: i64 = 0;
        let mut p: i64 = 0;
        let mut total: i64 = 0;
        let mut a: Vec<i64> = Vec::new();
        let mut s: Vec<i64> = Vec::new();
        let mut w: Vec<i64> = Vec::new();
        let mut out: Vec<i64> = Vec::new();
        n = (nums.len() as i64);
        a = vec![0i64; (n) as usize];
        s = vec![0i64; ((n + 1i64)) as usize];
        w = vec![0i64; ((n + 1i64)) as usize];
        i = 0i64;
        while (i < n) {
            a[(i) as usize] = (nums[(i) as usize] as i64);
            j = (i + 1i64);
            d = a[(i) as usize];
            wd = (j * d);
            while (j <= n) {
                s[(j) as usize] = (s[(j) as usize] + d);
                w[(j) as usize] = (w[(j) as usize] + wd);
                j = (j + (j & (-j)));
            }
            i = (i + 1i64);
        }
        out = vec![0i64; ((queries.len() as i64)) as usize];
        count = 0i64;
        q = 0i64;
        while (q < (queries.len() as i64)) {
            op = (queries[(q) as usize][(0i64) as usize] as i64);
            l = (queries[(q) as usize][(1i64) as usize] as i64);
            r = (queries[(q) as usize][(2i64) as usize] as i64);
            if (op == 1i64) {
                d = (r - a[(l) as usize]);
                a[(l) as usize] = r;
                j = (l + 1i64);
                wd = (j * d);
                while (j <= n) {
                    s[(j) as usize] = (s[(j) as usize] + d);
                    w[(j) as usize] = (w[(j) as usize] + wd);
                    j = (j + (j & (-j)));
                }
            } else {
                p = 0i64;
                total = 0i64;
                j = (r + 1i64);
                while (j > 0i64) {
                    p = (p + s[(j) as usize]);
                    total = (total + w[(j) as usize]);
                    j = (j - (j & (-j)));
                }
                j = l;
                while (j > 0i64) {
                    p = (p - s[(j) as usize]);
                    total = (total - w[(j) as usize]);
                    j = (j - (j & (-j)));
                }
                out[(count) as usize] = (total - (l * p));
                count = (count + 1i64);
            }
            q = (q + 1i64);
        }
        return (0..(count as usize)).map(|iResult| out[iResult]).collect();
    }
}
