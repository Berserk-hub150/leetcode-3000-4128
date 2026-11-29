class Solution(object):
    def maxDifference(self,nums):
        next1=next2=0
        for i in range(len(nums)-1,-1,-1):
            x=nums[i]; v=x-next1 if x%3==0 else x+next1
            if i+1<len(nums):
                s=x+nums[i+1]; v=max(v,s-next2 if s%3==0 else s+next2)
            next2,next1=next1,v
        return next1
