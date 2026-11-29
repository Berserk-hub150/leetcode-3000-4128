impl Solution {
    pub fn max_revenue(positions: Vec<i32>, revenue: Vec<i32>, gap: i32, boost: i64) -> i64 {
        let mut n: i64 = 0;
        let mut i: i64 = 0;
        let mut width: i64 = 0;
        let mut ans: i64 = 0;
        let mut base: i64 = 0;
        let mut lo: i64 = 0;
        let mut hi: i64 = 0;
        let mut left: i64 = 0;
        let mut mid: i64 = 0;
        let mut endIndex: i64 = 0;
        let mut j: i64 = 0;
        let mut k: i64 = 0;
        let mut x: Vec<i64> = Vec::new();
        let mut a: Vec<i64> = Vec::new();
        let mut sx: Vec<i64> = Vec::new();
        let mut sa: Vec<i64> = Vec::new();
        let mut pre: Vec<i64> = Vec::new();
        let mut suf: Vec<i64> = Vec::new();
        n = (positions.len() as i64);
        x = vec![0i64; (n) as usize];
        a = vec![0i64; (n) as usize];
        i = 0i64;
        while (i < n) {
            x[(i) as usize] = (positions[(i) as usize] as i64);
            a[(i) as usize] = (revenue[(i) as usize] as i64);
            i = (i + 1i64);
        }
        sx = vec![0i64; (n) as usize];
        sa = vec![0i64; (n) as usize];
        width = 1i64;
        while (width < n) {
            base = 0i64;
            while (base < n) {
                mid = std::cmp::min(n, (base + width));
                endIndex = std::cmp::min(n, (base + (2i64 * width)));
                i = base;
                j = mid;
                k = base;
                while (k < endIndex) {
                    if ((j >= endIndex) || ((i < mid) && (x[(i) as usize] <= x[(j) as usize]))) {
                        sx[(k) as usize] = x[(i) as usize];
                        sa[(k) as usize] = a[(i) as usize];
                        i = (i + 1i64);
                    } else {
                        sx[(k) as usize] = x[(j) as usize];
                        sa[(k) as usize] = a[(j) as usize];
                        j = (j + 1i64);
                    }
                    k = (k + 1i64);
                }
                base = (base + (2i64 * width));
            }
            i = 0i64;
            while (i < n) {
                x[(i) as usize] = sx[(i) as usize];
                a[(i) as usize] = sa[(i) as usize];
                i = (i + 1i64);
            }
            width = (width * 2i64);
        }
        pre = vec![0i64; ((n + 1i64)) as usize];
        suf = vec![0i64; ((n + 1i64)) as usize];
        i = 0i64;
        while (i < n) {
            lo = 0i64;
            hi = i;
            while (lo < hi) {
                mid = ((lo + hi) / 2i64);
                if (x[(mid) as usize] <= (x[(i) as usize] - (gap as i64))) {
                    lo = (mid + 1i64);
                } else {
                    hi = mid;
                }
            }
            pre[((i + 1i64)) as usize] = std::cmp::max(pre[(i) as usize], (a[(i) as usize] + pre[(lo) as usize]));
            i = (i + 1i64);
        }
        i = (n - 1i64);
        while (i >= 0i64) {
            lo = (i + 1i64);
            hi = n;
            while (lo < hi) {
                mid = ((lo + hi) / 2i64);
                if (x[(mid) as usize] < (x[(i) as usize] + (gap as i64))) {
                    lo = (mid + 1i64);
                } else {
                    hi = mid;
                }
            }
            suf[(i) as usize] = std::cmp::max(suf[((i + 1i64)) as usize], (a[(i) as usize] + suf[(lo) as usize]));
            i = (i - 1i64);
        }
        ans = pre[(n) as usize];
        i = 0i64;
        while (i < n) {
            lo = 0i64;
            hi = i;
            while (lo < hi) {
                mid = ((lo + hi) / 2i64);
                if (x[(mid) as usize] <= (x[(i) as usize] - (2i64 * (gap as i64)))) {
                    lo = (mid + 1i64);
                } else {
                    hi = mid;
                }
            }
            left = lo;
            lo = (i + 1i64);
            hi = n;
            while (lo < hi) {
                mid = ((lo + hi) / 2i64);
                if (x[(mid) as usize] < (x[(i) as usize] + (2i64 * (gap as i64)))) {
                    lo = (mid + 1i64);
                } else {
                    hi = mid;
                }
            }
            ans = std::cmp::max(ans, ((pre[(left) as usize] + (a[(i) as usize] * boost)) + suf[(lo) as usize]));
            i = (i + 1i64);
        }
        return ans;
    }
}
