class Solution {
    static constexpr long long M=1000000007;
    long long power(long long a,int b) {
        long long r=1;
        for(;b;b>>=1,a=a*a%M) if(b&1) r=r*a%M;
        return r;
    }
public:
    int countValidStrings(int n,int k) {
        int first=min(n,k);
        return power(26,first)*power(25,n-first)%M;
    }
};
