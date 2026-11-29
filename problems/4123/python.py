class Solution:
    def minCost(self, nums: list[int]) -> int:
        # The first and last entries must be endpoints. Any even subset
        # of the interior can be paired, then the outer interval deleted.
        even, odd = 0, float('inf')
        for x in nums[1:-1]:
            even, odd = min(even, odd+x), min(odd, even+x)
        return nums[0]+nums[-1]+even
