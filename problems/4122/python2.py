import heapq
class Solution(object):
    def earliestActivationTimes(self,n,edges,requiredSignals):
        g=[[] for _ in range(n)]
        for u,v,d in edges: g[u].append((v,d))
        need=list(requiredSignals); ans=[-1]*n; ans[0]=0
        h=[(d,v) for v,d in g[0]]; heapq.heapify(h)
        while h:
            t,v=heapq.heappop(h)
            if ans[v]!=-1: continue
            need[v]-=1
            if need[v]==0:
                ans[v]=t
                for w,d in g[v]: heapq.heappush(h,(t+d,w))
        return ans
