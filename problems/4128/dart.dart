import "dart:math";
class Solution {
    List<int> rangeWeightedSum(List<int> nums, List<List<int>> queries) {
        int n = 0;
        int i = 0;
        int count = 0;
        int q = 0;
        int j = 0;
        int d = 0;
        int wd = 0;
        int op = 0;
        int l = 0;
        int r = 0;
        int p = 0;
        int total = 0;
        List<int> a = [];
        List<int> s = [];
        List<int> w = [];
        List<int> out = [];
        n = nums.length;
        a = List<int>.filled(n, 0);
        s = List<int>.filled((n + 1), 0);
        w = List<int>.filled((n + 1), 0);
        i = 0;
        while ((i < n)) {
            a[i] = nums[i];
            j = (i + 1);
            d = a[i];
            wd = (j * d);
            while ((j <= n)) {
                s[j] = (s[j] + d);
                w[j] = (w[j] + wd);
                j = (j + (j & (-j)));
            }
            i = (i + 1);
        }
        out = List<int>.filled(queries.length, 0);
        count = 0;
        q = 0;
        while ((q < queries.length)) {
            op = queries[q][0];
            l = queries[q][1];
            r = queries[q][2];
            if ((op == 1)) {
                d = (r - a[l]);
                a[l] = r;
                j = (l + 1);
                wd = (j * d);
                while ((j <= n)) {
                    s[j] = (s[j] + d);
                    w[j] = (w[j] + wd);
                    j = (j + (j & (-j)));
                }
            } else {
                p = 0;
                total = 0;
                j = (r + 1);
                while ((j > 0)) {
                    p = (p + s[j]);
                    total = (total + w[j]);
                    j = (j - (j & (-j)));
                }
                j = l;
                while ((j > 0)) {
                    p = (p - s[j]);
                    total = (total - w[j]);
                    j = (j - (j & (-j)));
                }
                out[count] = (total - (l * p));
                count = (count + 1);
            }
            q = (q + 1);
        }
        return out.sublist(0,count);
    }
}
