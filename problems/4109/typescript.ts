function countSuffix(nums: number[], target: number[]): number[] {
    let n = 0;
    let m = 0;
    let size = 0;
    let i = 0;
    let ks = 0;
    let zwidth = 0;
    let l = 0;
    let r = 0;
    let nonzero = 0;
    let count = 0;
    let lo = 0;
    let zbase = 0;
    let zi = 0;
    let x = 0;
    let qalo = 0;
    let qahi = 0;
    let idx = 0;
    let qblo = 0;
    let qbhi = 0;
    let start = 0;
    let zmid = 0;
    let zend = 0;
    let zj = 0;
    let zk = 0;
    let qamid = 0;
    let qbmid = 0;
    let qclo = 0;
    let qchi = 0;
    let qcmid = 0;
    let seq: number[] = [];
    let keys: number[] = [];
    let scratch: number[] = [];
    let z: number[] = [];
    let freq: number[] = [];
    let out: number[] = [];
    n = nums.length;
    m = target.length;
    size = ((n + m) + 1);
    seq = Array(size).fill(0);
    keys = Array((n + m)).fill(0);
    i = 0;
    while ((i < n)) {
        seq[i] = nums[i];
        keys[i] = nums[i];
        i = (i + 1);
    }
    seq[n] = (-9000000000000000);
    i = 0;
    while ((i < m)) {
        seq[((n + 1) + i)] = target[i];
        keys[(n + i)] = target[i];
        i = (i + 1);
    }
    ks = (n + m);
    scratch = Array(ks).fill(0);
    zwidth = 1;
    while ((zwidth < ks)) {
        zbase = 0;
        while ((zbase < ks)) {
            zmid = Math.min(ks, (zbase + zwidth));
            zend = Math.min(ks, (zbase + (2 * zwidth)));
            zi = zbase;
            zj = zmid;
            zk = zbase;
            while ((zk < zend)) {
                if (((zj >= zend) || ((zi < zmid) && (keys[zi] <= keys[zj])))) {
                    scratch[zk] = keys[zi];
                    zi = (zi + 1);
                } else {
                    scratch[zk] = keys[zj];
                    zj = (zj + 1);
                }
                zk = (zk + 1);
            }
            zbase = (zbase + (2 * zwidth));
        }
        zi = 0;
        while ((zi < ks)) {
            keys[zi] = scratch[zi];
            zi = (zi + 1);
        }
        zwidth = (zwidth * 2);
    }
    z = Array(size).fill(0);
    l = 0;
    r = 0;
    i = 1;
    while ((i < size)) {
        if ((i <= r)) {
            z[i] = Math.min(((r - i) + 1), z[(i - l)]);
        }
        while ((((i + z[i]) < size) && (seq[z[i]] === seq[(i + z[i])]))) {
            z[i] = (z[i] + 1);
        }
        if ((((i + z[i]) - 1) > r)) {
            l = i;
            r = ((i + z[i]) - 1);
        }
        i = (i + 1);
    }
    freq = Array(ks).fill(0);
    nonzero = 0;
    i = 0;
    while ((i < n)) {
        x = nums[i];
        qalo = 0;
        qahi = ks;
        while ((qalo < qahi)) {
            qamid = Math.trunc((qalo + qahi) / 2);
            if ((keys[qamid] < x)) {
                qalo = (qamid + 1);
            } else {
                qahi = qamid;
            }
        }
        idx = qalo;
        if ((freq[idx] === 0)) {
            nonzero = (nonzero + 1);
        }
        freq[idx] = (freq[idx] + 1);
        i = (i + 1);
    }
    out = Array(Math.max(0, ((m - n) + 1))).fill(0);
    count = 0;
    lo = 0;
    i = 0;
    while ((i < m)) {
        x = target[i];
        if (((i > 0) && (target[(i - 1)] < x))) {
            lo = i;
        }
        qblo = 0;
        qbhi = ks;
        while ((qblo < qbhi)) {
            qbmid = Math.trunc((qblo + qbhi) / 2);
            if ((keys[qbmid] < x)) {
                qblo = (qbmid + 1);
            } else {
                qbhi = qbmid;
            }
        }
        idx = qblo;
        if ((freq[idx] === 0)) {
            nonzero = (nonzero + 1);
        }
        freq[idx] = (freq[idx] - 1);
        if ((freq[idx] === 0)) {
            nonzero = (nonzero - 1);
        }
        start = ((i - n) + 1);
        if ((start >= 0)) {
            if ((nonzero === 0)) {
                out[count] = Math.max(0, ((Math.min(z[((n + 1) + start)], (n - 1)) - Math.max((lo - start), 0)) + 1));
            }
            count = (count + 1);
            x = target[start];
            qclo = 0;
            qchi = ks;
            while ((qclo < qchi)) {
                qcmid = Math.trunc((qclo + qchi) / 2);
                if ((keys[qcmid] < x)) {
                    qclo = (qcmid + 1);
                } else {
                    qchi = qcmid;
                }
            }
            idx = qclo;
            if ((freq[idx] === 0)) {
                nonzero = (nonzero + 1);
            }
            freq[idx] = (freq[idx] + 1);
            if ((freq[idx] === 0)) {
                nonzero = (nonzero - 1);
            }
        }
        i = (i + 1);
    }
    return out.slice(0,count);
}
