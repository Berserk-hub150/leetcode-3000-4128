impl Solution {
    pub fn count_suffix(nums: Vec<i32>, target: Vec<i32>) -> i32 {
        let mut n: i64 = 0;
        let mut i: i64 = 0;
        let mut zawidth: i64 = 0;
        let mut zbwidth: i64 = 0;
        let mut hi: i64 = 0;
        let mut lo: i64 = 0;
        let mut zabase: i64 = 0;
        let mut zai: i64 = 0;
        let mut zbbase: i64 = 0;
        let mut zbi: i64 = 0;
        let mut zamid: i64 = 0;
        let mut zaend: i64 = 0;
        let mut zaj: i64 = 0;
        let mut zak: i64 = 0;
        let mut zbmid: i64 = 0;
        let mut zbend: i64 = 0;
        let mut zbj: i64 = 0;
        let mut zbk: i64 = 0;
        let mut a: Vec<i64> = Vec::new();
        let mut b: Vec<i64> = Vec::new();
        let mut scratchA: Vec<i64> = Vec::new();
        let mut scratchB: Vec<i64> = Vec::new();
        n = (nums.len() as i64);
        a = vec![0i64; (n) as usize];
        b = vec![0i64; (n) as usize];
        i = 0i64;
        while (i < n) {
            a[(i) as usize] = (nums[(i) as usize] as i64);
            b[(i) as usize] = (target[(i) as usize] as i64);
            i = (i + 1i64);
        }
        scratchA = vec![0i64; (n) as usize];
        zawidth = 1i64;
        while (zawidth < n) {
            zabase = 0i64;
            while (zabase < n) {
                zamid = std::cmp::min(n, (zabase + zawidth));
                zaend = std::cmp::min(n, (zabase + (2i64 * zawidth)));
                zai = zabase;
                zaj = zamid;
                zak = zabase;
                while (zak < zaend) {
                    if ((zaj >= zaend) || ((zai < zamid) && (a[(zai) as usize] <= a[(zaj) as usize]))) {
                        scratchA[(zak) as usize] = a[(zai) as usize];
                        zai = (zai + 1i64);
                    } else {
                        scratchA[(zak) as usize] = a[(zaj) as usize];
                        zaj = (zaj + 1i64);
                    }
                    zak = (zak + 1i64);
                }
                zabase = (zabase + (2i64 * zawidth));
            }
            zai = 0i64;
            while (zai < n) {
                a[(zai) as usize] = scratchA[(zai) as usize];
                zai = (zai + 1i64);
            }
            zawidth = (zawidth * 2i64);
        }
        scratchB = vec![0i64; (n) as usize];
        zbwidth = 1i64;
        while (zbwidth < n) {
            zbbase = 0i64;
            while (zbbase < n) {
                zbmid = std::cmp::min(n, (zbbase + zbwidth));
                zbend = std::cmp::min(n, (zbbase + (2i64 * zbwidth)));
                zbi = zbbase;
                zbj = zbmid;
                zbk = zbbase;
                while (zbk < zbend) {
                    if ((zbj >= zbend) || ((zbi < zbmid) && (b[(zbi) as usize] <= b[(zbj) as usize]))) {
                        scratchB[(zbk) as usize] = b[(zbi) as usize];
                        zbi = (zbi + 1i64);
                    } else {
                        scratchB[(zbk) as usize] = b[(zbj) as usize];
                        zbj = (zbj + 1i64);
                    }
                    zbk = (zbk + 1i64);
                }
                zbbase = (zbbase + (2i64 * zbwidth));
            }
            zbi = 0i64;
            while (zbi < n) {
                b[(zbi) as usize] = scratchB[(zbi) as usize];
                zbi = (zbi + 1i64);
            }
            zbwidth = (zbwidth * 2i64);
        }
        i = 0i64;
        while (i < n) {
            if (a[(i) as usize] != b[(i) as usize]) {
                return (0i64) as i32;
            }
            i = (i + 1i64);
        }
        hi = (n - 1i64);
        i = 0i64;
        while (i < n) {
            if ((nums[(i) as usize] as i64) != (target[(i) as usize] as i64)) {
                hi = i;
                break;
            }
            i = (i + 1i64);
        }
        lo = 0i64;
        i = (n - 1i64);
        while (i > 0i64) {
            if ((target[((i - 1i64)) as usize] as i64) < (target[(i) as usize] as i64)) {
                lo = i;
                break;
            }
            i = (i - 1i64);
        }
        return (std::cmp::max(0i64, ((hi - lo) + 1i64))) as i32;
    }
}
