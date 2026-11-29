class Solution(object):
    def minBishopMoves(self, source, target):
        dr, dc = source[0] - target[0], source[1] - target[1]
        if (dr + dc) % 2:
            return -1
        if abs(dr) == abs(dc):
            return 1
        return 2
