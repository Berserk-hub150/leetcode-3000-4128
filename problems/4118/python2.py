import heapq
class Solution(object):
    def minOperations(self,nums):
        n=len(nums)
        if n<3: return -1
        def fit(a):
            h=[]; cost=0; out=[]
            for i,v in enumerate(a):
                x=max(1,v-i); cost+=x-(v-i)
                heapq.heappush(h,-x); heapq.heappush(h,-x)
                cost+=-heapq.heappop(h)-x; out.append((cost,-h[0]+i))
            return out
        l,r=fit(nums),fit(nums[::-1])[::-1]
        return min(l[i-1][0]+r[i+1][0]+max(0,max(l[i-1][1],r[i+1][1])+1-nums[i]) for i in range(1,n-1))
