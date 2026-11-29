class Solution(object):
    def countValidStrings(self,n,k):
        mod=10**9+7; t=min(n,k)
        return pow(26,t,mod)*pow(25,n-t,mod)%mod
