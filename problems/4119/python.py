class Solution:
    def minSetBits(self, nums: list[int], k: int) -> int:
        bits = max(1, max(nums).bit_length())
        size = 1 << bits
        count = [0] * bits
        bad = bytearray(size)
        for i, x in enumerate(nums):
            for b in range(bits):
                count[b] += (x >> b) & 1
                if i >= k:
                    count[b] -= (nums[i-k] >> b) & 1
            if i >= k-1:
                mask = sum(1 << b for b in range(bits) if count[b] == k)
                if not mask:
                    return -1
                bad[mask] = 1
        for b in range(bits):
            step = 1 << b
            for base in range(0, size, 2 * step):
                for i in range(base, base+step):
                    bad[i+step] |= bad[i]
        full = size-1
        return min(y.bit_count() for y in range(1,size) if not bad[full ^ y])
