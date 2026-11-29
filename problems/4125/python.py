class Solution:
    def findMirrorException(self, nums: list[int]) -> int:
        values = set(nums)
        return next((x for x in nums if int(str(x)[::-1]) not in values), -1)
