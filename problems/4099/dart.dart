import "dart:math";
class Solution {
    int minOperations(List<int> nums, List<int> locked, int k) {
        int n = 0;
        int inv = 0;
        int i = 0;
        int cnt = 0;
        int mx = 0;
        int start = 0;
        int x = 0;
        int j = 0;
        List<int> bit = [];
        n = nums.length;
        bit = List<int>.filled((n + 1), 0);
        inv = 0;
        i = (n - 1);
        while ((i >= 0)) {
            x = (nums[i] - 1);
            while ((x > 0)) {
                inv = (inv + bit[x]);
                x = (x - (x & (-x)));
            }
            x = nums[i];
            while ((x <= n)) {
                bit[x] = (bit[x] + 1);
                x = (x + (x & (-x)));
            }
            i = (i - 1);
        }
        cnt = 0;
        mx = 0;
        start = 0;
        i = 0;
        while ((i < n)) {
            mx = max(mx, nums[i]);
            if ((mx == (i + 1))) {
                if ((i > start)) {
                    j = start;
                    while ((j <= i)) {
                        cnt = (cnt + locked[j]);
                        j = (j + 1);
                    }
                }
                start = (i + 1);
            }
            i = (i + 1);
        }
        if ((cnt > k)) {
            return (-1);
        }
        return (cnt + inv);
    }
}
