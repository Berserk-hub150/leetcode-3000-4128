import "dart:math";
class Solution {
    int maxRevenue(List<int> positions, List<int> revenue, int gap, int boost) {
        int n = 0;
        int i = 0;
        int width = 0;
        int ans = 0;
        int base = 0;
        int lo = 0;
        int hi = 0;
        int left = 0;
        int mid = 0;
        int endIndex = 0;
        int j = 0;
        int k = 0;
        List<int> x = [];
        List<int> a = [];
        List<int> sx = [];
        List<int> sa = [];
        List<int> pre = [];
        List<int> suf = [];
        n = positions.length;
        x = List<int>.filled(n, 0);
        a = List<int>.filled(n, 0);
        i = 0;
        while ((i < n)) {
            x[i] = positions[i];
            a[i] = revenue[i];
            i = (i + 1);
        }
        sx = List<int>.filled(n, 0);
        sa = List<int>.filled(n, 0);
        width = 1;
        while ((width < n)) {
            base = 0;
            while ((base < n)) {
                mid = min(n, (base + width));
                endIndex = min(n, (base + (2 * width)));
                i = base;
                j = mid;
                k = base;
                while ((k < endIndex)) {
                    if (((j >= endIndex) || ((i < mid) && (x[i] <= x[j])))) {
                        sx[k] = x[i];
                        sa[k] = a[i];
                        i = (i + 1);
                    } else {
                        sx[k] = x[j];
                        sa[k] = a[j];
                        j = (j + 1);
                    }
                    k = (k + 1);
                }
                base = (base + (2 * width));
            }
            i = 0;
            while ((i < n)) {
                x[i] = sx[i];
                a[i] = sa[i];
                i = (i + 1);
            }
            width = (width * 2);
        }
        pre = List<int>.filled((n + 1), 0);
        suf = List<int>.filled((n + 1), 0);
        i = 0;
        while ((i < n)) {
            lo = 0;
            hi = i;
            while ((lo < hi)) {
                mid = ((lo + hi) ~/ 2);
                if ((x[mid] <= (x[i] - gap))) {
                    lo = (mid + 1);
                } else {
                    hi = mid;
                }
            }
            pre[(i + 1)] = max(pre[i], (a[i] + pre[lo]));
            i = (i + 1);
        }
        i = (n - 1);
        while ((i >= 0)) {
            lo = (i + 1);
            hi = n;
            while ((lo < hi)) {
                mid = ((lo + hi) ~/ 2);
                if ((x[mid] < (x[i] + gap))) {
                    lo = (mid + 1);
                } else {
                    hi = mid;
                }
            }
            suf[i] = max(suf[(i + 1)], (a[i] + suf[lo]));
            i = (i - 1);
        }
        ans = pre[n];
        i = 0;
        while ((i < n)) {
            lo = 0;
            hi = i;
            while ((lo < hi)) {
                mid = ((lo + hi) ~/ 2);
                if ((x[mid] <= (x[i] - (2 * gap)))) {
                    lo = (mid + 1);
                } else {
                    hi = mid;
                }
            }
            left = lo;
            lo = (i + 1);
            hi = n;
            while ((lo < hi)) {
                mid = ((lo + hi) ~/ 2);
                if ((x[mid] < (x[i] + (2 * gap)))) {
                    lo = (mid + 1);
                } else {
                    hi = mid;
                }
            }
            ans = max(ans, ((pre[left] + (a[i] * boost)) + suf[lo]));
            i = (i + 1);
        }
        return ans;
    }
}
