from collections import Counter
class Solution(object):
    def countSpecialIntegers(self, nums):
        counts = Counter(x for i, x in enumerate(nums) if i == 0 or x != nums[i-1])
        return sum(v == 1 for v in counts.values())
