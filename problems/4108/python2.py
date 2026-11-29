class Solution(object):
    def minCost(self,n,colors,edges):
        g=[[] for _ in range(n)]
        for u,v in edges: g[u].append(v); g[v].append(u)
        parent=[-2]*n; parent[0]=-1; order=[0]
        for u in order:
            for v in g[u]:
                if parent[v]==-2: parent[v]=u; order.append(v)
        size=[1]*n; dp=[0]*n; total=mn=0
        for u in reversed(order):
            for v in g[u]:
                if parent[v]==u: size[u]+=size[v]; dp[u]+=min(0,dp[v])
            if colors[u]=='R': total+=size[u]; dp[u]-=size[u]
            else: dp[u]+=size[u]
            mn=min(mn,dp[u])
        return total+mn
