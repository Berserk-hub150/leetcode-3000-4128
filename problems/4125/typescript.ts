function findMirrorException(nums: number[]): number {
    let n = 0;
    let i = 0;
    let zwidth = 0;
    let zbase = 0;
    let zi = 0;
    let x = 0;
    let rev = 0;
    let qlo = 0;
    let qhi = 0;
    let idx = 0;
    let zmid = 0;
    let zend = 0;
    let zj = 0;
    let zk = 0;
    let qmid = 0;
    let a: number[] = [];
    let scratch: number[] = [];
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
    i = 0;
    while ((i < n)) {
        x = nums[i];
        rev = 0;
        while ((x > 0)) {
            rev = ((rev * 10) + (x % 10));
            x = Math.trunc(x / 10);
        }
        qlo = 0;
        qhi = n;
        while ((qlo < qhi)) {
            qmid = Math.trunc((qlo + qhi) / 2);
            if ((a[qmid] < rev)) {
                qlo = (qmid + 1);
            } else {
                qhi = qmid;
            }
        }
        idx = qlo;
        if (((idx === n) || (a[idx] !== rev))) {
            return nums[i];
        }
        i = (i + 1);
    }
    return (-1);
}
