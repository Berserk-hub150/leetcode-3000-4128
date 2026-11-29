class Solution(object):
    def minOperations(self, nums, locked, k):
        n=len(nums); bit=[0]*(n+1); inv=0
        for x in reversed(nums):
            i=x-1
            while i:
                inv+=bit[i]; i-=i&-i
            i=x
            while i<=n:
                bit[i]+=1; i+=i&-i
        cnt=mx=start=0
        for i,x in enumerate(nums):
            mx=max(mx,x)
            if mx==i+1:
                if i>start: cnt+=sum(locked[start:i+1])
                start=i+1
        return -1 if cnt>k else cnt+inv
