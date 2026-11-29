class Solution(object):
    def findMismatchedSegments(self,s1,s2):
        ans=[]; i=0
        while i<len(s1):
            if s1[i]==s2[i]: i+=1; continue
            j=i+1
            while j<len(s1) and s1[j]!=s2[j]: j+=1
            ans.append([s1[i:j],s2[i:j]]); i=j
        return ans
