import heapq

class Solution:
    def earliestActivationTimes(self, n: int, edges: list[list[int]], requiredSignals: list[int]) -> list[int]:
        graph = [[] for _ in range(n)]
        for u,v,d in edges:
            graph[u].append((v,d))
        remaining = requiredSignals[:]
        ans = [-1]*n
        ans[0] = 0
        events = [(d,v) for v,d in graph[0]]
        heapq.heapify(events)
        while events:
            t,v = heapq.heappop(events)
            if ans[v] != -1:
                continue
            remaining[v] -= 1
            if remaining[v] == 0:
                ans[v] = t
                for w,d in graph[v]:
                    heapq.heappush(events,(t+d,w))
        return ans
