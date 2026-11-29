class Solution(object):
    def calculateScore(self, a, b):
        x, y = bin(a).count('1'), bin(b).count('1')
        return x*y if x >= y else y//x
