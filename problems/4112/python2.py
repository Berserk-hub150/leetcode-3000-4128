class Solution(object):
    def maxScore(self,parent,op,score):
        n=len(parent); children=[[] for _ in range(n)]
        for i in range(1,n): children[parent[i]].append(i)
        order=[0]
        for u in order: order.extend(children[u])
        dp=list(score)
        for u in reversed(order):
            if children[u]:
                vals=[dp[v] for v in children[u]]; m=min(vals)
                dp[u]+=sum(vals)-(min(0,m) if op[u]==0 else m)
        return dp[0]
