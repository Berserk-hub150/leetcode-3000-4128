import "dart:math";
class Solution {
    List<int> countSuffix(List<int> nums, List<int> target) {
        int n = 0;
        int m = 0;
        int size = 0;
        int i = 0;
        int ks = 0;
        int zwidth = 0;
        int l = 0;
        int r = 0;
        int nonzero = 0;
        int count = 0;
        int lo = 0;
        int zbase = 0;
        int zi = 0;
        int x = 0;
        int qalo = 0;
        int qahi = 0;
        int idx = 0;
        int qblo = 0;
        int qbhi = 0;
        int start = 0;
        int zmid = 0;
        int zend = 0;
        int zj = 0;
        int zk = 0;
        int qamid = 0;
        int qbmid = 0;
        int qclo = 0;
        int qchi = 0;
        int qcmid = 0;
        List<int> seq = [];
        List<int> keys = [];
        List<int> scratch = [];
        List<int> z = [];
        List<int> freq = [];
        List<int> out = [];
        n = nums.length;
        m = target.length;
        size = ((n + m) + 1);
        seq = List<int>.filled(size, 0);
        keys = List<int>.filled((n + m), 0);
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
        scratch = List<int>.filled(ks, 0);
        zwidth = 1;
        while ((zwidth < ks)) {
            zbase = 0;
            while ((zbase < ks)) {
                zmid = min(ks, (zbase + zwidth));
                zend = min(ks, (zbase + (2 * zwidth)));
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
        z = List<int>.filled(size, 0);
        l = 0;
        r = 0;
        i = 1;
        while ((i < size)) {
            if ((i <= r)) {
                z[i] = min(((r - i) + 1), z[(i - l)]);
            }
            while ((((i + z[i]) < size) && (seq[z[i]] == seq[(i + z[i])]))) {
                z[i] = (z[i] + 1);
            }
            if ((((i + z[i]) - 1) > r)) {
                l = i;
                r = ((i + z[i]) - 1);
            }
            i = (i + 1);
        }
        freq = List<int>.filled(ks, 0);
        nonzero = 0;
        i = 0;
        while ((i < n)) {
            x = nums[i];
            qalo = 0;
            qahi = ks;
            while ((qalo < qahi)) {
                qamid = ((qalo + qahi) ~/ 2);
                if ((keys[qamid] < x)) {
                    qalo = (qamid + 1);
                } else {
                    qahi = qamid;
                }
            }
            idx = qalo;
            if ((freq[idx] == 0)) {
                nonzero = (nonzero + 1);
            }
            freq[idx] = (freq[idx] + 1);
            i = (i + 1);
        }
        out = List<int>.filled(max(0, ((m - n) + 1)), 0);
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
                qbmid = ((qblo + qbhi) ~/ 2);
                if ((keys[qbmid] < x)) {
                    qblo = (qbmid + 1);
                } else {
                    qbhi = qbmid;
                }
            }
            idx = qblo;
            if ((freq[idx] == 0)) {
                nonzero = (nonzero + 1);
            }
            freq[idx] = (freq[idx] - 1);
            if ((freq[idx] == 0)) {
                nonzero = (nonzero - 1);
            }
            start = ((i - n) + 1);
            if ((start >= 0)) {
                if ((nonzero == 0)) {
                    out[count] = max(0, ((min(z[((n + 1) + start)], (n - 1)) - max((lo - start), 0)) + 1));
                }
                count = (count + 1);
                x = target[start];
                qclo = 0;
                qchi = ks;
                while ((qclo < qchi)) {
                    qcmid = ((qclo + qchi) ~/ 2);
                    if ((keys[qcmid] < x)) {
                        qclo = (qcmid + 1);
                    } else {
                        qchi = qcmid;
                    }
                }
                idx = qclo;
                if ((freq[idx] == 0)) {
                    nonzero = (nonzero + 1);
                }
                freq[idx] = (freq[idx] + 1);
                if ((freq[idx] == 0)) {
                    nonzero = (nonzero - 1);
                }
            }
            i = (i + 1);
        }
        return out.sublist(0,count);
    }
}
