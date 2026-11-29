public class Solution {
    public int CountDominantElements(int[] nums) {
        int n = nums.Length;
        if (n == 1) return 1;
        int ans = (nums[0] >= nums[1] ? 1 : 0) + (nums[n-1] >= nums[n-2] ? 1 : 0);
        for (int i = 1; i < n-1; i++)
            if (2L*nums[i] >= (long)nums[i-1]+nums[i+1]) ans++;
        return ans;
    }
}
