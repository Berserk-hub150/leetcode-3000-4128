class Solution:
    def countValidStrings(self, n: int, k: int) -> int:
        mod = 10**9+7
        first = min(n,k)
        return pow(26,first,mod)*pow(25,n-first,mod)%mod
