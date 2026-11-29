impl Solution {
    pub fn count_suffix(nums: Vec<i32>, target: Vec<i32>) -> Vec<i32> {
        let mut n: i64 = 0;
        let mut m: i64 = 0;
        let mut size: i64 = 0;
        let mut i: i64 = 0;
        let mut ks: i64 = 0;
        let mut zwidth: i64 = 0;
        let mut l: i64 = 0;
        let mut r: i64 = 0;
        let mut nonzero: i64 = 0;
        let mut count: i64 = 0;
        let mut lo: i64 = 0;
        let mut zbase: i64 = 0;
        let mut zi: i64 = 0;
        let mut x: i64 = 0;
        let mut qalo: i64 = 0;
        let mut qahi: i64 = 0;
        let mut idx: i64 = 0;
        let mut qblo: i64 = 0;
        let mut qbhi: i64 = 0;
        let mut start: i64 = 0;
        let mut zmid: i64 = 0;
        let mut zend: i64 = 0;
        let mut zj: i64 = 0;
        let mut zk: i64 = 0;
        let mut qamid: i64 = 0;
        let mut qbmid: i64 = 0;
        let mut qclo: i64 = 0;
        let mut qchi: i64 = 0;
        let mut qcmid: i64 = 0;
        let mut seq: Vec<i64> = Vec::new();
        let mut keys: Vec<i64> = Vec::new();
        let mut scratch: Vec<i64> = Vec::new();
        let mut z: Vec<i64> = Vec::new();
        let mut freq: Vec<i64> = Vec::new();
        let mut out: Vec<i64> = Vec::new();
        n = (nums.len() as i64);
        m = (target.len() as i64);
        size = ((n + m) + 1i64);
        seq = vec![0i64; (size) as usize];
        keys = vec![0i64; ((n + m)) as usize];
        i = 0i64;
        while (i < n) {
            seq[(i) as usize] = (nums[(i) as usize] as i64);
            keys[(i) as usize] = (nums[(i) as usize] as i64);
            i = (i + 1i64);
        }
        seq[(n) as usize] = (-9000000000000000i64);
        i = 0i64;
        while (i < m) {
            seq[(((n + 1i64) + i)) as usize] = (target[(i) as usize] as i64);
            keys[((n + i)) as usize] = (target[(i) as usize] as i64);
            i = (i + 1i64);
        }
        ks = (n + m);
        scratch = vec![0i64; (ks) as usize];
        zwidth = 1i64;
        while (zwidth < ks) {
            zbase = 0i64;
            while (zbase < ks) {
                zmid = std::cmp::min(ks, (zbase + zwidth));
                zend = std::cmp::min(ks, (zbase + (2i64 * zwidth)));
                zi = zbase;
                zj = zmid;
                zk = zbase;
                while (zk < zend) {
                    if ((zj >= zend) || ((zi < zmid) && (keys[(zi) as usize] <= keys[(zj) as usize]))) {
                        scratch[(zk) as usize] = keys[(zi) as usize];
                        zi = (zi + 1i64);
                    } else {
                        scratch[(zk) as usize] = keys[(zj) as usize];
                        zj = (zj + 1i64);
                    }
                    zk = (zk + 1i64);
                }
                zbase = (zbase + (2i64 * zwidth));
            }
            zi = 0i64;
            while (zi < ks) {
                keys[(zi) as usize] = scratch[(zi) as usize];
                zi = (zi + 1i64);
            }
            zwidth = (zwidth * 2i64);
        }
        z = vec![0i64; (size) as usize];
        l = 0i64;
        r = 0i64;
        i = 1i64;
        while (i < size) {
            if (i <= r) {
                z[(i) as usize] = std::cmp::min(((r - i) + 1i64), z[((i - l)) as usize]);
            }
            while (((i + z[(i) as usize]) < size) && (seq[(z[(i) as usize]) as usize] == seq[((i + z[(i) as usize])) as usize])) {
                z[(i) as usize] = (z[(i) as usize] + 1i64);
            }
            if (((i + z[(i) as usize]) - 1i64) > r) {
                l = i;
                r = ((i + z[(i) as usize]) - 1i64);
            }
            i = (i + 1i64);
        }
        freq = vec![0i64; (ks) as usize];
        nonzero = 0i64;
        i = 0i64;
        while (i < n) {
            x = (nums[(i) as usize] as i64);
            qalo = 0i64;
            qahi = ks;
            while (qalo < qahi) {
                qamid = ((qalo + qahi) / 2i64);
                if (keys[(qamid) as usize] < x) {
                    qalo = (qamid + 1i64);
                } else {
                    qahi = qamid;
                }
            }
            idx = qalo;
            if (freq[(idx) as usize] == 0i64) {
                nonzero = (nonzero + 1i64);
            }
            freq[(idx) as usize] = (freq[(idx) as usize] + 1i64);
            i = (i + 1i64);
        }
        out = vec![0i64; (std::cmp::max(0i64, ((m - n) + 1i64))) as usize];
        count = 0i64;
        lo = 0i64;
        i = 0i64;
        while (i < m) {
            x = (target[(i) as usize] as i64);
            if ((i > 0i64) && ((target[((i - 1i64)) as usize] as i64) < x)) {
                lo = i;
            }
            qblo = 0i64;
            qbhi = ks;
            while (qblo < qbhi) {
                qbmid = ((qblo + qbhi) / 2i64);
                if (keys[(qbmid) as usize] < x) {
                    qblo = (qbmid + 1i64);
                } else {
                    qbhi = qbmid;
                }
            }
            idx = qblo;
            if (freq[(idx) as usize] == 0i64) {
                nonzero = (nonzero + 1i64);
            }
            freq[(idx) as usize] = (freq[(idx) as usize] - 1i64);
            if (freq[(idx) as usize] == 0i64) {
                nonzero = (nonzero - 1i64);
            }
            start = ((i - n) + 1i64);
            if (start >= 0i64) {
                if (nonzero == 0i64) {
                    out[(count) as usize] = std::cmp::max(0i64, ((std::cmp::min(z[(((n + 1i64) + start)) as usize], (n - 1i64)) - std::cmp::max((lo - start), 0i64)) + 1i64));
                }
                count = (count + 1i64);
                x = (target[(start) as usize] as i64);
                qclo = 0i64;
                qchi = ks;
                while (qclo < qchi) {
                    qcmid = ((qclo + qchi) / 2i64);
                    if (keys[(qcmid) as usize] < x) {
                        qclo = (qcmid + 1i64);
                    } else {
                        qchi = qcmid;
                    }
                }
                idx = qclo;
                if (freq[(idx) as usize] == 0i64) {
                    nonzero = (nonzero + 1i64);
                }
                freq[(idx) as usize] = (freq[(idx) as usize] + 1i64);
                if (freq[(idx) as usize] == 0i64) {
                    nonzero = (nonzero - 1i64);
                }
            }
            i = (i + 1i64);
        }
        return (0..(count as usize)).map(|iResult| out[iResult] as i32).collect();
    }
}
