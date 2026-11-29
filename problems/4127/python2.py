from bisect import bisect_left,bisect_right
class Solution(object):
    def maxRevenue(self,positions,revenue,gap,boost):
        pairs=sorted(zip(positions,revenue)); x=[p for p,v in pairs]; a=[v for p,v in pairs]; n=len(x)
        pre=[0]*(n+1); suf=[0]*(n+1)
        for i in range(n): pre[i+1]=max(pre[i],a[i]+pre[bisect_right(x,x[i]-gap,0,i)])
        for i in range(n-1,-1,-1): suf[i]=max(suf[i+1],a[i]+suf[bisect_left(x,x[i]+gap,i+1)])
        ans=pre[n]
        for i,p in enumerate(x): ans=max(ans,pre[bisect_right(x,p-2*gap,0,i)]+a[i]*boost+suf[bisect_left(x,p+2*gap,i+1)])
        return ans
