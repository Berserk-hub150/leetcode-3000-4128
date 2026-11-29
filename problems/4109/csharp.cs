public class Solution {
    public int[] CountSuffix(int[] nums, int[] target) {
        long n = 0;
        long m = 0;
        long size = 0;
        long i = 0;
        long ks = 0;
        long zwidth = 0;
        long l = 0;
        long r = 0;
        long nonzero = 0;
        long count = 0;
        long lo = 0;
        long zbase = 0;
        long zi = 0;
        long x = 0;
        long qalo = 0;
        long qahi = 0;
        long idx = 0;
        long qblo = 0;
        long qbhi = 0;
        long start = 0;
        long zmid = 0;
        long zend = 0;
        long zj = 0;
        long zk = 0;
        long qamid = 0;
        long qbmid = 0;
        long qclo = 0;
        long qchi = 0;
        long qcmid = 0;
        long[] seq = null;
        long[] keys = null;
        long[] scratch = null;
        long[] z = null;
        long[] freq = null;
        long[] out = null;
        n = nums.Length;
        m = target.Length;
        size = ((n + m) + 1L);
        seq = new long[(int)(size)];
        System.Array.Fill(seq, 0L);
        keys = new long[(int)((n + m))];
        System.Array.Fill(keys, 0L);
        i = 0L;
        while ((i < n)) {
            seq[(int)(i)] = nums[(int)(i)];
            keys[(int)(i)] = nums[(int)(i)];
            i = (i + 1L);
        }
        seq[(int)(n)] = (-9000000000000000L);
        i = 0L;
        while ((i < m)) {
            seq[(int)(((n + 1L) + i))] = target[(int)(i)];
            keys[(int)((n + i))] = target[(int)(i)];
            i = (i + 1L);
        }
        ks = (n + m);
        scratch = new long[(int)(ks)];
        System.Array.Fill(scratch, 0L);
        zwidth = 1L;
        while ((zwidth < ks)) {
            zbase = 0L;
            while ((zbase < ks)) {
                zmid = System.Math.Min(ks, (zbase + zwidth));
                zend = System.Math.Min(ks, (zbase + (2L * zwidth)));
                zi = zbase;
                zj = zmid;
                zk = zbase;
                while ((zk < zend)) {
                    if (((zj >= zend) || ((zi < zmid) && (keys[(int)(zi)] <= keys[(int)(zj)])))) {
                        scratch[(int)(zk)] = keys[(int)(zi)];
                        zi = (zi + 1L);
                    } else {
                        scratch[(int)(zk)] = keys[(int)(zj)];
                        zj = (zj + 1L);
                    }
                    zk = (zk + 1L);
                }
                zbase = (zbase + (2L * zwidth));
            }
            zi = 0L;
            while ((zi < ks)) {
                keys[(int)(zi)] = scratch[(int)(zi)];
                zi = (zi + 1L);
            }
            zwidth = (zwidth * 2L);
        }
        z = new long[(int)(size)];
        System.Array.Fill(z, 0L);
        l = 0L;
        r = 0L;
        i = 1L;
        while ((i < size)) {
            if ((i <= r)) {
                z[(int)(i)] = System.Math.Min(((r - i) + 1L), z[(int)((i - l))]);
            }
            while ((((i + z[(int)(i)]) < size) && (seq[(int)(z[(int)(i)])] == seq[(int)((i + z[(int)(i)]))]))) {
                z[(int)(i)] = (z[(int)(i)] + 1L);
            }
            if ((((i + z[(int)(i)]) - 1L) > r)) {
                l = i;
                r = ((i + z[(int)(i)]) - 1L);
            }
            i = (i + 1L);
        }
        freq = new long[(int)(ks)];
        System.Array.Fill(freq, 0L);
        nonzero = 0L;
        i = 0L;
        while ((i < n)) {
            x = nums[(int)(i)];
            qalo = 0L;
            qahi = ks;
            while ((qalo < qahi)) {
                qamid = ((qalo + qahi) / 2L);
                if ((keys[(int)(qamid)] < x)) {
                    qalo = (qamid + 1L);
                } else {
                    qahi = qamid;
                }
            }
            idx = qalo;
            if ((freq[(int)(idx)] == 0L)) {
                nonzero = (nonzero + 1L);
            }
            freq[(int)(idx)] = (freq[(int)(idx)] + 1L);
            i = (i + 1L);
        }
        out = new long[(int)(System.Math.Max(0L, ((m - n) + 1L)))];
        System.Array.Fill(out, 0L);
        count = 0L;
        lo = 0L;
        i = 0L;
        while ((i < m)) {
            x = target[(int)(i)];
            if (((i > 0L) && (target[(int)((i - 1L))] < x))) {
                lo = i;
            }
            qblo = 0L;
            qbhi = ks;
            while ((qblo < qbhi)) {
                qbmid = ((qblo + qbhi) / 2L);
                if ((keys[(int)(qbmid)] < x)) {
                    qblo = (qbmid + 1L);
                } else {
                    qbhi = qbmid;
                }
            }
            idx = qblo;
            if ((freq[(int)(idx)] == 0L)) {
                nonzero = (nonzero + 1L);
            }
            freq[(int)(idx)] = (freq[(int)(idx)] - 1L);
            if ((freq[(int)(idx)] == 0L)) {
                nonzero = (nonzero - 1L);
            }
            start = ((i - n) + 1L);
            if ((start >= 0L)) {
                if ((nonzero == 0L)) {
                    out[(int)(count)] = System.Math.Max(0L, ((System.Math.Min(z[(int)(((n + 1L) + start))], (n - 1L)) - System.Math.Max((lo - start), 0L)) + 1L));
                }
                count = (count + 1L);
                x = target[(int)(start)];
                qclo = 0L;
                qchi = ks;
                while ((qclo < qchi)) {
                    qcmid = ((qclo + qchi) / 2L);
                    if ((keys[(int)(qcmid)] < x)) {
                        qclo = (qcmid + 1L);
                    } else {
                        qchi = qcmid;
                    }
                }
                idx = qclo;
                if ((freq[(int)(idx)] == 0L)) {
                    nonzero = (nonzero + 1L);
                }
                freq[(int)(idx)] = (freq[(int)(idx)] + 1L);
                if ((freq[(int)(idx)] == 0L)) {
                    nonzero = (nonzero - 1L);
                }
            }
            i = (i + 1L);
        }
        int[] result = new int[(int)count];
        for (int iResult=0; iResult<count; ++iResult) result[iResult] = (int)out[iResult];
        return result;
    }
}
