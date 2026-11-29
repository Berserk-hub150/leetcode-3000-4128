import "dart:math";
class Solution {
    List<List<int>> findDisappearedNumbers(List<int> nums, int lower, int upper) {
        int n = 0;
        int i = 0;
        int zwidth = 0;
        int count = 0;
        int pre = 0;
        int zbase = 0;
        int zi = 0;
        int x = 0;
        int zmid = 0;
        int zend = 0;
        int zj = 0;
        int zk = 0;
        List<int> a = [];
        List<int> scratch = [];
        List<int> out = [];
        n = nums.length;
        a = List<int>.filled(n, 0);
        i = 0;
        while ((i < n)) {
            a[i] = nums[i];
            i = (i + 1);
        }
        scratch = List<int>.filled(n, 0);
        zwidth = 1;
        while ((zwidth < n)) {
            zbase = 0;
            while ((zbase < n)) {
                zmid = min(n, (zbase + zwidth));
                zend = min(n, (zbase + (2 * zwidth)));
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
        out = List<int>.filled((2 * (n + 1)), 0);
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
                pre = max(pre, (x + 1));
            }
            i = (i + 1);
        }
        if ((pre <= upper)) {
            out[(2 * count)] = pre;
            out[((2 * count) + 1)] = upper;
            count = (count + 1);
        }
        return List<List<int>>.generate(count, (iResult) => [out[2*iResult],out[2*iResult+1]]);
    }
}
