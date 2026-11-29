public class Solution {
    public int MaximumLength(int[] nums, int k) {
        long n = 0;
        long i = 0;
        long zwidth = 0;
        long ans = 0;
        long zbase = 0;
        long zi = 0;
        long x = 0;
        long y = 0;
        long qalo = 0;
        long qahi = 0;
        long idx = 0;
        long qblo = 0;
        long qbhi = 0;
        long j = 0;
        long v = 0;
        long zmid = 0;
        long zend = 0;
        long zj = 0;
        long zk = 0;
        long qamid = 0;
        long qbmid = 0;
        long[] a = null;
        long[] scratch = null;
        long[] dp = null;
        n = nums.Length;
        a = new long[(int)(n)];
        System.Array.Fill(a, 0L);
        i = 0L;
        while ((i < n)) {
            a[(int)(i)] = (nums[(int)(i)] % k);
            i = (i + 1L);
        }
        scratch = new long[(int)(n)];
        System.Array.Fill(scratch, 0L);
        zwidth = 1L;
        while ((zwidth < n)) {
            zbase = 0L;
            while ((zbase < n)) {
                zmid = System.Math.Min(n, (zbase + zwidth));
                zend = System.Math.Min(n, (zbase + (2L * zwidth)));
                zi = zbase;
                zj = zmid;
                zk = zbase;
                while ((zk < zend)) {
                    if (((zj >= zend) || ((zi < zmid) && (a[(int)(zi)] <= a[(int)(zj)])))) {
                        scratch[(int)(zk)] = a[(int)(zi)];
                        zi = (zi + 1L);
                    } else {
                        scratch[(int)(zk)] = a[(int)(zj)];
                        zj = (zj + 1L);
                    }
                    zk = (zk + 1L);
                }
                zbase = (zbase + (2L * zwidth));
            }
            zi = 0L;
            while ((zi < n)) {
                a[(int)(zi)] = scratch[(int)(zi)];
                zi = (zi + 1L);
            }
            zwidth = (zwidth * 2L);
        }
        dp = new long[(int)(n)];
        System.Array.Fill(dp, 0L);
        ans = 1L;
        i = 0L;
        while ((i < n)) {
            x = (nums[(int)(i)] % k);
            y = ((k - x) % k);
            qalo = 0L;
            qahi = n;
            while ((qalo < qahi)) {
                qamid = ((qalo + qahi) / 2L);
                if ((a[(int)(qamid)] < x)) {
                    qalo = (qamid + 1L);
                } else {
                    qahi = qamid;
                }
            }
            idx = qalo;
            qblo = 0L;
            qbhi = n;
            while ((qblo < qbhi)) {
                qbmid = ((qblo + qbhi) / 2L);
                if ((a[(int)(qbmid)] < y)) {
                    qblo = (qbmid + 1L);
                } else {
                    qbhi = qbmid;
                }
            }
            j = qblo;
            v = 1L;
            if (((j < n) && (a[(int)(j)] == y))) {
                v = (dp[(int)(j)] + 1L);
            }
            dp[(int)(idx)] = System.Math.Max(dp[(int)(idx)], v);
            ans = System.Math.Max(ans, v);
            i = (i + 1L);
        }
        return (int)(ans);
    }
}
