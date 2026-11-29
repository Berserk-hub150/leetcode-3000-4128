class Solution(object):
    def peakValleyDifference(self, nums):
        ans = 0
        for i in xrange(1, len(nums) - 1):
            a, b, c = nums[i-1:i+2]
            if a < b > c:
                ans += b
            elif a > b < c:
                ans -= b
        return ans
