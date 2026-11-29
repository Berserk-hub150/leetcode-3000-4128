from collections import Counter
class Solution(object):
    def countSuffix(self,nums,target):
        if Counter(nums)!=Counter(target): return 0
        n=len(nums); hi=n-1; lo=0
        for i in range(n):
            if nums[i]!=target[i]: hi=i; break
        for i in range(n-1,0,-1):
            if target[i-1]<target[i]: lo=i; break
        return max(0,hi-lo+1)
