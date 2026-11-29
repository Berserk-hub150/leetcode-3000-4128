impl Solution {
    pub fn find_mirror_exception(nums: Vec<i32>) -> i32 {
        let mut n: i64 = 0;
        let mut i: i64 = 0;
        let mut zwidth: i64 = 0;
        let mut zbase: i64 = 0;
        let mut zi: i64 = 0;
        let mut x: i64 = 0;
        let mut rev: i64 = 0;
        let mut qlo: i64 = 0;
        let mut qhi: i64 = 0;
        let mut idx: i64 = 0;
        let mut zmid: i64 = 0;
        let mut zend: i64 = 0;
        let mut zj: i64 = 0;
        let mut zk: i64 = 0;
        let mut qmid: i64 = 0;
        let mut a: Vec<i64> = Vec::new();
        let mut scratch: Vec<i64> = Vec::new();
        n = (nums.len() as i64);
        a = vec![0i64; (n) as usize];
        i = 0i64;
        while (i < n) {
            a[(i) as usize] = (nums[(i) as usize] as i64);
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
        i = 0i64;
        while (i < n) {
            x = (nums[(i) as usize] as i64);
            rev = 0i64;
            while (x > 0i64) {
                rev = ((rev * 10i64) + (x % 10i64));
                x = (x / 10i64);
            }
            qlo = 0i64;
            qhi = n;
            while (qlo < qhi) {
                qmid = ((qlo + qhi) / 2i64);
                if (a[(qmid) as usize] < rev) {
                    qlo = (qmid + 1i64);
                } else {
                    qhi = qmid;
                }
            }
            idx = qlo;
            if ((idx == n) || (a[(idx) as usize] != rev)) {
                return ((nums[(i) as usize] as i64)) as i32;
            }
            i = (i + 1i64);
        }
        return ((-1i64)) as i32;
    }
}
