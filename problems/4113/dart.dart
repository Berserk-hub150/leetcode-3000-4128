import "dart:math";
class Solution {
    int maxDifference(List<int> nums) {
        int n = 0;
        int next1 = 0;
        int next2 = 0;
        int i = 0;
        int x = 0;
        int v = 0;
        int s = 0;
        int t = 0;
        n = nums.length;
        next1 = 0;
        next2 = 0;
        i = (n - 1);
        while ((i >= 0)) {
            x = nums[i];
            v = (x + next1);
            if (((x % 3) == 0)) {
                v = (x - next1);
            }
            if (((i + 1) < n)) {
                s = (x + nums[(i + 1)]);
                t = (s + next2);
                if (((s % 3) == 0)) {
                    t = (s - next2);
                }
                v = max(v, t);
            }
            next2 = next1;
            next1 = v;
            i = (i - 1);
        }
        return next1;
    }
}
