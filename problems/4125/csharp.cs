public class Solution {
    public int FindMirrorException(int[] nums) {
        long n = 0;
        long i = 0;
        long zwidth = 0;
        long zbase = 0;
        long zi = 0;
        long x = 0;
        long rev = 0;
        long qlo = 0;
        long qhi = 0;
        long idx = 0;
        long zmid = 0;
        long zend = 0;
        long zj = 0;
        long zk = 0;
        long qmid = 0;
        long[] a = null;
        long[] scratch = null;
        n = nums.Length;
        a = new long[(int)(n)];
        System.Array.Fill(a, 0L);
        i = 0L;
        while ((i < n)) {
            a[(int)(i)] = nums[(int)(i)];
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
        i = 0L;
        while ((i < n)) {
            x = nums[(int)(i)];
            rev = 0L;
            while ((x > 0L)) {
                rev = ((rev * 10L) + (x % 10L));
                x = (x / 10L);
            }
            qlo = 0L;
            qhi = n;
            while ((qlo < qhi)) {
                qmid = ((qlo + qhi) / 2L);
                if ((a[(int)(qmid)] < rev)) {
                    qlo = (qmid + 1L);
                } else {
                    qhi = qmid;
                }
            }
            idx = qlo;
            if (((idx == n) || (a[(int)(idx)] != rev))) {
                return (int)(nums[(int)(i)]);
            }
            i = (i + 1L);
        }
        return (int)((-1L));
    }
}
