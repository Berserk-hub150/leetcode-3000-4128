import "dart:math";
class Solution {
    int minCost(List<int> nums) {
        int n = 0;
        int ans = 0;
        int l = 0;
        int r = 0;
        int x = 0;
        n = nums.length;
        ans = 9000000000000000;
        l = 0;
        r = 0;
        while ((r < n)) {
            x = nums[r];
            if (((r == (n - 1)) || (x != nums[(r + 1)]))) {
                if (((r > 0) && (l < (n - 1)))) {
                    ans = min(ans, ((((l + n) - r) - 1) * x));
                }
                l = (r + 1);
            }
            r = (r + 1);
        }
        return ans;
    }
}
