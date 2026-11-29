class Solution(object):
    def rangeWeightedSum(self,nums,queries):
        n=len(nums); a=list(nums); plain=[0]*(n+1); weighted=[0]*(n+1)
        def add(i,d):
            w=(i+1)*d; i+=1
            while i<=n: plain[i]+=d; weighted[i]+=w; i+=i&-i
        def prefix(i):
            p=w=0
            while i: p+=plain[i]; w+=weighted[i]; i-=i&-i
            return p,w
        for i,v in enumerate(a): add(i,v)
        ans=[]
        for op,l,r in queries:
            if op==1: add(l,r-a[l]); a[l]=r
            else:
                p1,w1=prefix(l); p2,w2=prefix(r+1); ans.append(w2-w1-l*(p2-p1))
        return ans
