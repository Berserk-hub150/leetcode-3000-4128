import "dart:math";
class Solution {
    int countConsistent(List<int> nums) {
        int n = 0;
        int ans = 0;
        int i = 0;
        int a = 0;
        int b = 0;
        int j = 0;
        n = nums.length;
        ans = 0;
        i = 0;
        while ((i < n)) {
            a = nums[i];
            b = a;
            j = i;
            while ((j < n)) {
                a = (a & nums[j]);
                b = min(b, nums[j]);
                if ((a == b)) {
                    ans = (ans + 1);
                }
                j = (j + 1);
            }
            i = (i + 1);
        }
        return ans;
    }
}
