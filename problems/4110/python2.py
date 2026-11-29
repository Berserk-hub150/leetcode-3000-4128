class Solution(object):
    def maximumLength(self,nums,k):
        best={}; ans=1
        for x in nums:
            x%=k; v=best.get((-x)%k,0)+1
            best[x]=max(best.get(x,0),v); ans=max(ans,v)
        return ans
