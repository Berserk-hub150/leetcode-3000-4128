import "dart:math";
class Solution {
    int findMirrorException(List<int> nums) {
        int n = 0;
        int i = 0;
        int zwidth = 0;
        int zbase = 0;
        int zi = 0;
        int x = 0;
        int rev = 0;
        int qlo = 0;
        int qhi = 0;
        int idx = 0;
        int zmid = 0;
        int zend = 0;
        int zj = 0;
        int zk = 0;
        int qmid = 0;
        List<int> a = [];
        List<int> scratch = [];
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
        i = 0;
        while ((i < n)) {
            x = nums[i];
            rev = 0;
            while ((x > 0)) {
                rev = ((rev * 10) + (x % 10));
                x = (x ~/ 10);
            }
            qlo = 0;
            qhi = n;
            while ((qlo < qhi)) {
                qmid = ((qlo + qhi) ~/ 2);
                if ((a[qmid] < rev)) {
                    qlo = (qmid + 1);
                } else {
                    qhi = qmid;
                }
            }
            idx = qlo;
            if (((idx == n) || (a[idx] != rev))) {
                return nums[i];
            }
            i = (i + 1);
        }
        return (-1);
    }
}
