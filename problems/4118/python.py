import heapq

class Solution:
    def minOperations(self, nums: list[int]) -> int:
        n = len(nums)
        if n < 3:
            return -1

        # Strictly increasing heights become nondecreasing after subtracting i.
        def fit(a):
            heap, cost, result = [], 0, []
            for i, v in enumerate(a):
                x = max(1, v - i)
                cost += x - (v - i)
                heapq.heappush(heap, -x)
                heapq.heappush(heap, -x)
                cost += -heapq.heappop(heap) - x
                result.append((cost, -heap[0] + i))
            return result

        left, right = fit(nums), fit(nums[::-1])[::-1]
        return min(left[i-1][0] + right[i+1][0]
                   + max(0, max(left[i-1][1], right[i+1][1]) + 1 - nums[i])
                   for i in range(1, n-1))
