function findDisappearedNumbers(nums, lower, upper) {
    let n = 0;
    let i = 0;
    let zwidth = 0;
    let count = 0;
    let pre = 0;
    let zbase = 0;
    let zi = 0;
    let x = 0;
    let zmid = 0;
    let zend = 0;
    let zj = 0;
    let zk = 0;
    let a = [];
    let scratch = [];
    let out = [];
    n = nums.length;
    a = Array(n).fill(0);
    i = 0;
    while ((i < n)) {
        a[i] = nums[i];
        i = (i + 1);
    }
    scratch = Array(n).fill(0);
    zwidth = 1;
    while ((zwidth < n)) {
        zbase = 0;
        while ((zbase < n)) {
            zmid = Math.min(n, (zbase + zwidth));
            zend = Math.min(n, (zbase + (2 * zwidth)));
            zi = zbase;
            zj = zmid;
            zk = zbase;
            while ((zk < zend)) {
                if (((zj >= zend) || ((zi < zmid) && (a[zi] <= a[zj])))) {
                    scratch[zk] = a[zi];
                    zi = (zi + 1);
                } else {
                    scratch[zk] = a[zj];
                    zj = (zj + 1);
                }
                zk = (zk + 1);
            }
            zbase = (zbase + (2 * zwidth));
        }
        zi = 0;
        while ((zi < n)) {
            a[zi] = scratch[zi];
            zi = (zi + 1);
        }
        zwidth = (zwidth * 2);
    }
    out = Array((2 * (n + 1))).fill(0);
    count = 0;
    pre = lower;
    i = 0;
    while ((i < n)) {
        x = a[i];
        if (((x >= lower) && (x <= upper))) {
            if ((x > pre)) {
                out[(2 * count)] = pre;
                out[((2 * count) + 1)] = (x - 1);
                count = (count + 1);
            }
            pre = Math.max(pre, (x + 1));
        }
        i = (i + 1);
    }
    if ((pre <= upper)) {
        out[(2 * count)] = pre;
        out[((2 * count) + 1)] = upper;
        count = (count + 1);
    }
    return Array.from({length:count}, (_, iResult) => [out[2*iResult],out[2*iResult+1]]);
}
