class Solution {
  int peakValleyDifference(List<int> nums) {
    int ans = 0;
    for (int i = 1; i + 1 < nums.length; i++) {
      final a = nums[i-1], b = nums[i], c = nums[i+1];
      if (a < b && b > c) ans += b;
      else if (a > b && b < c) ans -= b;
    }
    return ans;
  }
}
