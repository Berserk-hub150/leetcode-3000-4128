class Solution(object):
    def sumOfGoodIntegers(self,n,k):
        mod=10**9+7
        def upto(v):
            if v<0: return 0
            dp={True:(1,0)}
            for i in range(max(n,v).bit_length()-1,-1,-1):
                nd={}
                for tight,(cnt,s) in dp.items():
                    up=(v>>i)&1 if tight else 1
                    for b in range(up+1):
                        if b and (n>>i)&1: continue
                        t=tight and b==up; c0,s0=nd.get(t,(0,0))
                        nd[t]=(c0+cnt,(s0+s+cnt*(b<<i))%mod)
                dp=nd
            return sum(s for c,s in dp.values())%mod
        return (upto(n+k)-upto(max(1,n-k)-1))%mod
