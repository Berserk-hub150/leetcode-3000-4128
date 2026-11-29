class Solution {
    private static final long MOD=1000000007L;
    private long power(long a,int b) {
        long r=1;
        while(b>0) {
            if((b&1)!=0) r=r*a%MOD;
            a=a*a%MOD;
            b>>=1;
        }
        return r;
    }
    public int countValidStrings(int n,int k) {
        int first=Math.min(n,k);
        return (int)(power(26,first)*power(25,n-first)%MOD);
    }
}
