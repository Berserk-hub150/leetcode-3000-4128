impl Solution {
    pub fn maximum_length(nums: Vec<i32>, k: i32) -> i32 {
        let mut n: i64 = 0;
        let mut i: i64 = 0;
        let mut zwidth: i64 = 0;
        let mut ans: i64 = 0;
        let mut zbase: i64 = 0;
        let mut zi: i64 = 0;
        let mut x: i64 = 0;
        let mut y: i64 = 0;
        let mut qalo: i64 = 0;
        let mut qahi: i64 = 0;
        let mut idx: i64 = 0;
        let mut qblo: i64 = 0;
        let mut qbhi: i64 = 0;
        let mut j: i64 = 0;
        let mut v: i64 = 0;
        let mut zmid: i64 = 0;
        let mut zend: i64 = 0;
        let mut zj: i64 = 0;
        let mut zk: i64 = 0;
        let mut qamid: i64 = 0;
        let mut qbmid: i64 = 0;
        let mut a: Vec<i64> = Vec::new();
        let mut scratch: Vec<i64> = Vec::new();
        let mut dp: Vec<i64> = Vec::new();
        n = (nums.len() as i64);
        a = vec![0i64; (n) as usize];
        i = 0i64;
        while (i < n) {
            a[(i) as usize] = ((nums[(i) as usize] as i64) % (k as i64));
            i = (i + 1i64);
        }
        scratch = vec![0i64; (n) as usize];
        zwidth = 1i64;
        while (zwidth < n) {
            zbase = 0i64;
            while (zbase < n) {
                zmid = std::cmp::min(n, (zbase + zwidth));
                zend = std::cmp::min(n, (zbase + (2i64 * zwidth)));
                zi = zbase;
                zj = zmid;
                zk = zbase;
                while (zk < zend) {
                    if ((zj >= zend) || ((zi < zmid) && (a[(zi) as usize] <= a[(zj) as usize]))) {
                        scratch[(zk) as usize] = a[(zi) as usize];
                        zi = (zi + 1i64);
                    } else {
                        scratch[(zk) as usize] = a[(zj) as usize];
                        zj = (zj + 1i64);
                    }
                    zk = (zk + 1i64);
                }
                zbase = (zbase + (2i64 * zwidth));
            }
            zi = 0i64;
            while (zi < n) {
                a[(zi) as usize] = scratch[(zi) as usize];
                zi = (zi + 1i64);
            }
            zwidth = (zwidth * 2i64);
        }
        dp = vec![0i64; (n) as usize];
        ans = 1i64;
        i = 0i64;
        while (i < n) {
            x = ((nums[(i) as usize] as i64) % (k as i64));
            y = (((k as i64) - x) % (k as i64));
            qalo = 0i64;
            qahi = n;
            while (qalo < qahi) {
                qamid = ((qalo + qahi) / 2i64);
                if (a[(qamid) as usize] < x) {
                    qalo = (qamid + 1i64);
                } else {
                    qahi = qamid;
                }
            }
            idx = qalo;
            qblo = 0i64;
            qbhi = n;
            while (qblo < qbhi) {
                qbmid = ((qblo + qbhi) / 2i64);
                if (a[(qbmid) as usize] < y) {
                    qblo = (qbmid + 1i64);
                } else {
                    qbhi = qbmid;
                }
            }
            j = qblo;
            v = 1i64;
            if ((j < n) && (a[(j) as usize] == y)) {
                v = (dp[(j) as usize] + 1i64);
            }
            dp[(idx) as usize] = std::cmp::max(dp[(idx) as usize], v);
            ans = std::cmp::max(ans, v);
            i = (i + 1i64);
        }
        return (ans) as i32;
    }
}
