class Solution {
  int countSpecialIntegers(List<int> nums) {
    final counts = List<int>.filled(101, 0);
    for (int i=0; i<nums.length; ++i) {
      if (i == 0 || nums[i] != nums[i-1]) counts[nums[i]]++;
    }
    return counts.where((c) => c == 1).length;
  }
}
