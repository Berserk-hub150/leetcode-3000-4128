impl Solution {
    pub fn sum_of_good_integers(n: i64, k: i64) -> i32 {
        let mut modulus: i64 = 0;
        let mut hi: i64 = 0;
        let mut lo: i64 = 0;
        let mut weight: i64 = 0;
        let mut ans: i64 = 0;
        let mut side: i64 = 0;
        let mut bound: i64 = 0;
        let mut ct0: i64 = 0;
        let mut ct1: i64 = 0;
        let mut sum0: i64 = 0;
        let mut sum1: i64 = 0;
        let mut w: i64 = 0;
        let mut total: i64 = 0;
        let mut bn: i64 = 0;
        let mut bv: i64 = 0;
        let mut nct0: i64 = 0;
        let mut nct1: i64 = 0;
        let mut nsum0: i64 = 0;
        let mut nsum1: i64 = 0;
        let mut tight: i64 = 0;
        let mut cnt: i64 = 0;
        let mut up: i64 = 0;
        let mut cur: i64 = 0;
        let mut val: i64 = 0;
        modulus = 1000000007i64;
        hi = (n + k);
        lo = (std::cmp::max(1i64, (n - k)) - 1i64);
        weight = 1i64;
        while ((weight * 2i64) <= hi) {
            weight = (weight * 2i64);
        }
        ans = 0i64;
        side = 0i64;
        while (side < 2i64) {
            bound = hi;
            if (side == 1i64) {
                bound = lo;
            }
            ct0 = 0i64;
            ct1 = 1i64;
            sum0 = 0i64;
            sum1 = 0i64;
            w = weight;
            while (w > 0i64) {
                bn = ((n / w) % 2i64);
                bv = ((bound / w) % 2i64);
                nct0 = 0i64;
                nct1 = 0i64;
                nsum0 = 0i64;
                nsum1 = 0i64;
                tight = 0i64;
                while (tight < 2i64) {
                    cnt = ct0;
                    total = sum0;
                    up = 1i64;
                    if (tight == 1i64) {
                        cnt = ct1;
                        total = sum1;
                        up = bv;
                    }
                    cur = 0i64;
                    while (cur <= up) {
                        if ((cur == 0i64) || (bn == 0i64)) {
                            val = ((total + ((cnt * ((cur * w) % modulus)) % modulus)) % modulus);
                            if ((tight == 1i64) && (cur == up)) {
                                nct1 = ((nct1 + cnt) % modulus);
                                nsum1 = ((nsum1 + val) % modulus);
                            } else {
                                nct0 = ((nct0 + cnt) % modulus);
                                nsum0 = ((nsum0 + val) % modulus);
                            }
                        }
                        cur = (cur + 1i64);
                    }
                    tight = (tight + 1i64);
                }
                ct0 = nct0;
                ct1 = nct1;
                sum0 = nsum0;
                sum1 = nsum1;
                w = (w / 2i64);
            }
            total = ((sum0 + sum1) % modulus);
            if (side == 0i64) {
                ans = total;
            } else {
                ans = (((ans - total) + modulus) % modulus);
            }
            side = (side + 1i64);
        }
        return (ans) as i32;
    }
}
