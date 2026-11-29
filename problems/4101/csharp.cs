public class Solution {
    public int[][] FindDisappearedNumbers(int[] nums, int lower, int upper) {
        long n = 0;
        long i = 0;
        long zwidth = 0;
        long count = 0;
        long pre = 0;
        long zbase = 0;
        long zi = 0;
        long x = 0;
        long zmid = 0;
        long zend = 0;
        long zj = 0;
        long zk = 0;
        long[] a = null;
        long[] scratch = null;
        long[] out = null;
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
        out = new long[(int)((2L * (n + 1L)))];
        System.Array.Fill(out, 0L);
        count = 0L;
        pre = lower;
        i = 0L;
        while ((i < n)) {
            x = a[(int)(i)];
            if (((x >= lower) && (x <= upper))) {
                if ((x > pre)) {
                    out[(int)((2L * count))] = pre;
                    out[(int)(((2L * count) + 1L))] = (x - 1L);
                    count = (count + 1L);
                }
                pre = System.Math.Max(pre, (x + 1L));
            }
            i = (i + 1L);
        }
        if ((pre <= upper)) {
            out[(int)((2L * count))] = pre;
            out[(int)(((2L * count) + 1L))] = upper;
            count = (count + 1L);
        }
        int[][] result = new int[(int)count][];
        for (int iResult=0; iResult<count; ++iResult) result[iResult] = new int[]{(int)out[2*iResult],(int)out[2*iResult+1]};
        return result;
    }
}
