class Solution(object):
    def countValidSubstrings(self,s):
        a=b=c=-1; ans=0
        for i,x in enumerate(s):
            if x=='a': a=i
            elif x=='b': b=a
            elif x=='c': c=b
            ans+=i-c
        return ans
