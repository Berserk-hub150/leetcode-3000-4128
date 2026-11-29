class Solution(object):
    def minActivationCost(self, edges, values):
        parity=[bin(v).count('1')%2 for v in values]
        best=[float('inf')]*len(values); ans=float('inf')
        for u,v,c in edges:
            if parity[u]==parity[v]: ans=min(ans,c)
            else:
                if parity[u]: u,v=v,u
                ans=min(ans,best[u]+c); best[u]=min(best[u],c)
        return -1 if ans==float('inf') else ans
