class Solution(object):
    def countValidSubstrings(self,s):
        ans=0; last=-1
        for i in range(len(s)):
            if i>=2 and s[i-2:i+1]=='abc': last=i-2
            ans+=i-last
        return ans
