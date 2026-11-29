class Solution(object):
    def countConsistent(self,nums):
        n=len(nums); left=[-1]*n; stack=[]
        for i,x in enumerate(nums):
            while stack and nums[stack[-1]]&x==x: stack.pop()
            if stack: left[i]=stack[-1]
            stack.append(i)
        ans=0; stack=[]
        for i in range(n-1,-1,-1):
            x=nums[i]
            while stack and nums[stack[-1]]!=x and nums[stack[-1]]&x==x: stack.pop()
            right=stack[-1] if stack else n
            ans+=(i-left[i])*(right-i); stack.append(i)
        return ans
