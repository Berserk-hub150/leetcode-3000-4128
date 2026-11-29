from bisect import bisect_left, bisect_right

class Solution:
    def maxRevenue(self, positions: list[int], revenue: list[int], gap: int, boost: int) -> int:
        pairs = sorted(zip(positions,revenue))
        x = [p for p,v in pairs]
        a = [v for p,v in pairs]
        n = len(x)
        pre, suf = [0]*(n+1), [0]*(n+1)
        for i in range(n):
            j = bisect_right(x,x[i]-gap,0,i)
            pre[i+1] = max(pre[i],a[i]+pre[j])
        for i in range(n-1,-1,-1):
            j = bisect_left(x,x[i]+gap,i+1)
            suf[i] = max(suf[i+1],a[i]+suf[j])
        ans = pre[n]
        for i,p in enumerate(x):
            l = bisect_right(x,p-2*gap,0,i)
            r = bisect_left(x,p+2*gap,i+1)
            ans = max(ans,pre[l]+a[i]*boost+suf[r])
        return ans
