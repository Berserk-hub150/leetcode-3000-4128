public class Solution {
    public int PeakValleyDifference(int[] nums) {
        int ans = 0;
        for (int i = 1; i + 1 < nums.Length; i++) {
            int a = nums[i-1], b = nums[i], c = nums[i+1];
            if (a < b && b > c) ans += b;
            else if (a > b && b < c) ans -= b;
        }
        return ans;
    }
}
