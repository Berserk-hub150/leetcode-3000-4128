class Solution(object):
    def findMirrorException(self,nums):
        values=set(nums)
        for x in nums:
            if int(str(x)[::-1]) not in values: return x
        return -1
