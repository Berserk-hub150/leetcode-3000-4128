class Solution(object):
    def minQueenMoves(self, source, target):
        dr, dc = source[0] - target[0], source[1] - target[1]
        if dr == 0 and dc == 0:
            return 0
        if dr == 0 or dc == 0 or abs(dr) == abs(dc):
            return 1
        return 2
