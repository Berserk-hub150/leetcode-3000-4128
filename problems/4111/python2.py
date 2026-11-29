class Solution(object):
    def countConsistent(self,nums):
        ans=0
        for i in range(len(nums)):
            a=b=nums[i]
            for j in range(i,len(nums)):
                a&=nums[j]; b=min(b,nums[j]); ans+=a==b
        return ans
