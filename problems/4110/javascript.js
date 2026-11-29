function maximumLength(nums, k) {
    let n = 0;
    let i = 0;
    let zwidth = 0;
    let ans = 0;
    let zbase = 0;
    let zi = 0;
    let x = 0;
    let y = 0;
    let qalo = 0;
    let qahi = 0;
    let idx = 0;
    let qblo = 0;
    let qbhi = 0;
    let j = 0;
    let v = 0;
    let zmid = 0;
    let zend = 0;
    let zj = 0;
    let zk = 0;
    let qamid = 0;
    let qbmid = 0;
    let a = [];
    let scratch = [];
    let dp = [];
    n = nums.length;
    a = Array(n).fill(0);
    i = 0;
    while ((i < n)) {
        a[i] = (nums[i] % k);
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
    dp = Array(n).fill(0);
    ans = 1;
    i = 0;
    while ((i < n)) {
        x = (nums[i] % k);
        y = ((k - x) % k);
        qalo = 0;
        qahi = n;
        while ((qalo < qahi)) {
            qamid = Math.trunc((qalo + qahi) / 2);
            if ((a[qamid] < x)) {
                qalo = (qamid + 1);
            } else {
                qahi = qamid;
            }
        }
        idx = qalo;
        qblo = 0;
        qbhi = n;
        while ((qblo < qbhi)) {
            qbmid = Math.trunc((qblo + qbhi) / 2);
            if ((a[qbmid] < y)) {
                qblo = (qbmid + 1);
            } else {
                qbhi = qbmid;
            }
        }
        j = qblo;
        v = 1;
        if (((j < n) && (a[j] === y))) {
            v = (dp[j] + 1);
        }
        dp[idx] = Math.max(dp[idx], v);
        ans = Math.max(ans, v);
        i = (i + 1);
    }
    return ans;
}
