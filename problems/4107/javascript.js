function countSuffix(nums, target) {
    let n = 0;
    let i = 0;
    let zawidth = 0;
    let zbwidth = 0;
    let hi = 0;
    let lo = 0;
    let zabase = 0;
    let zai = 0;
    let zbbase = 0;
    let zbi = 0;
    let zamid = 0;
    let zaend = 0;
    let zaj = 0;
    let zak = 0;
    let zbmid = 0;
    let zbend = 0;
    let zbj = 0;
    let zbk = 0;
    let a = [];
    let b = [];
    let scratchA = [];
    let scratchB = [];
    n = nums.length;
    a = Array(n).fill(0);
    b = Array(n).fill(0);
    i = 0;
    while ((i < n)) {
        a[i] = nums[i];
        b[i] = target[i];
        i = (i + 1);
    }
    scratchA = Array(n).fill(0);
    zawidth = 1;
    while ((zawidth < n)) {
        zabase = 0;
        while ((zabase < n)) {
            zamid = Math.min(n, (zabase + zawidth));
            zaend = Math.min(n, (zabase + (2 * zawidth)));
            zai = zabase;
            zaj = zamid;
            zak = zabase;
            while ((zak < zaend)) {
                if (((zaj >= zaend) || ((zai < zamid) && (a[zai] <= a[zaj])))) {
                    scratchA[zak] = a[zai];
                    zai = (zai + 1);
                } else {
                    scratchA[zak] = a[zaj];
                    zaj = (zaj + 1);
                }
                zak = (zak + 1);
            }
            zabase = (zabase + (2 * zawidth));
        }
        zai = 0;
        while ((zai < n)) {
            a[zai] = scratchA[zai];
            zai = (zai + 1);
        }
        zawidth = (zawidth * 2);
    }
    scratchB = Array(n).fill(0);
    zbwidth = 1;
    while ((zbwidth < n)) {
        zbbase = 0;
        while ((zbbase < n)) {
            zbmid = Math.min(n, (zbbase + zbwidth));
            zbend = Math.min(n, (zbbase + (2 * zbwidth)));
            zbi = zbbase;
            zbj = zbmid;
            zbk = zbbase;
            while ((zbk < zbend)) {
                if (((zbj >= zbend) || ((zbi < zbmid) && (b[zbi] <= b[zbj])))) {
                    scratchB[zbk] = b[zbi];
                    zbi = (zbi + 1);
                } else {
                    scratchB[zbk] = b[zbj];
                    zbj = (zbj + 1);
                }
                zbk = (zbk + 1);
            }
            zbbase = (zbbase + (2 * zbwidth));
        }
        zbi = 0;
        while ((zbi < n)) {
            b[zbi] = scratchB[zbi];
            zbi = (zbi + 1);
        }
        zbwidth = (zbwidth * 2);
    }
    i = 0;
    while ((i < n)) {
        if ((a[i] !== b[i])) {
            return 0;
        }
        i = (i + 1);
    }
    hi = (n - 1);
    i = 0;
    while ((i < n)) {
        if ((nums[i] !== target[i])) {
            hi = i;
            break;
        }
        i = (i + 1);
    }
    lo = 0;
    i = (n - 1);
    while ((i > 0)) {
        if ((target[(i - 1)] < target[i])) {
            lo = i;
            break;
        }
        i = (i - 1);
    }
    return Math.max(0, ((hi - lo) + 1));
}
