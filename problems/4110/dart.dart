import "dart:math";
class Solution {
    int maximumLength(List<int> nums, int k) {
        int n = 0;
        int i = 0;
        int zwidth = 0;
        int ans = 0;
        int zbase = 0;
        int zi = 0;
        int x = 0;
        int y = 0;
        int qalo = 0;
        int qahi = 0;
        int idx = 0;
        int qblo = 0;
        int qbhi = 0;
        int j = 0;
        int v = 0;
        int zmid = 0;
        int zend = 0;
        int zj = 0;
        int zk = 0;
        int qamid = 0;
        int qbmid = 0;
        List<int> a = [];
        List<int> scratch = [];
        List<int> dp = [];
        n = nums.length;
        a = List<int>.filled(n, 0);
        i = 0;
        while ((i < n)) {
            a[i] = (nums[i] % k);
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
        dp = List<int>.filled(n, 0);
        ans = 1;
        i = 0;
        while ((i < n)) {
            x = (nums[i] % k);
            y = ((k - x) % k);
            qalo = 0;
            qahi = n;
            while ((qalo < qahi)) {
                qamid = ((qalo + qahi) ~/ 2);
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
                qbmid = ((qblo + qbhi) ~/ 2);
                if ((a[qbmid] < y)) {
                    qblo = (qbmid + 1);
                } else {
                    qbhi = qbmid;
                }
            }
            j = qblo;
            v = 1;
            if (((j < n) && (a[j] == y))) {
                v = (dp[j] + 1);
            }
            dp[idx] = max(dp[idx], v);
            ans = max(ans, v);
            i = (i + 1);
        }
        return ans;
    }
}
