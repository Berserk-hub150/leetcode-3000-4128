public class Solution {
    public int CountSpecialIntegers(int[] nums) {
        int[] counts = new int[101];
        int ans = 0;
        for (int i=0; i<nums.Length; i++)
            if (i == 0 || nums[i] != nums[i-1]) counts[nums[i]]++;
        foreach (int c in counts) if (c == 1) ans++;
        return ans;
    }
}
