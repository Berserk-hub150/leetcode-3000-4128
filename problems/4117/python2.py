class Solution(object):
    def minRange(self,a,b,c):
        a,b,c=sorted([a,b,c])
        return min(c-a,b)
