class Solution(object):
    def countDominantElements(self, nums):
        n = len(nums)
        if n == 1: return 1
        ans = int(nums[0] >= nums[1]) + int(nums[-1] >= nums[-2])
        for i in xrange(1, n-1):
            ans += 2*nums[i] >= nums[i-1]+nums[i+1]
        return ans
