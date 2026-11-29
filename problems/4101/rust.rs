impl Solution {
    pub fn find_disappeared_numbers(nums: Vec<i32>, lower: i32, upper: i32) -> Vec<Vec<i32>> {
        let mut n: i64 = 0;
        let mut i: i64 = 0;
        let mut zwidth: i64 = 0;
        let mut count: i64 = 0;
        let mut pre: i64 = 0;
        let mut zbase: i64 = 0;
        let mut zi: i64 = 0;
        let mut x: i64 = 0;
        let mut zmid: i64 = 0;
        let mut zend: i64 = 0;
        let mut zj: i64 = 0;
        let mut zk: i64 = 0;
        let mut a: Vec<i64> = Vec::new();
        let mut scratch: Vec<i64> = Vec::new();
        let mut out: Vec<i64> = Vec::new();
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
        out = vec![0i64; ((2i64 * (n + 1i64))) as usize];
        count = 0i64;
        pre = (lower as i64);
        i = 0i64;
        while (i < n) {
            x = a[(i) as usize];
            if ((x >= (lower as i64)) && (x <= (upper as i64))) {
                if (x > pre) {
                    out[((2i64 * count)) as usize] = pre;
                    out[(((2i64 * count) + 1i64)) as usize] = (x - 1i64);
                    count = (count + 1i64);
                }
                pre = std::cmp::max(pre, (x + 1i64));
            }
            i = (i + 1i64);
        }
        if (pre <= (upper as i64)) {
            out[((2i64 * count)) as usize] = pre;
            out[(((2i64 * count) + 1i64)) as usize] = (upper as i64);
            count = (count + 1i64);
        }
        return (0..(count as usize)).map(|iResult| vec![out[2*iResult] as i32,out[2*iResult+1] as i32]).collect();
    }
}
