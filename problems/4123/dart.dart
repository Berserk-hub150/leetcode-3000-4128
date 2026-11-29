import "dart:math";
class Solution {
    int minCost(List<int> nums) {
        int n = 0;
        int even = 0;
        int odd = 0;
        int i = 0;
        int x = 0;
        int newEven = 0;
        n = nums.length;
        even = 0;
        odd = 9000000000000000;
        i = 1;
        while (((i + 1) < n)) {
            x = nums[i];
            newEven = min(even, (odd + x));
            odd = min(odd, (even + x));
            even = newEven;
            i = (i + 1);
        }
        return ((nums[0] + nums[(n - 1)]) + even);
    }
}
