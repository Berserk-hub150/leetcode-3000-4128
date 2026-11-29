class Solution {
public:
    int minSetBits(vector<int>& nums, int k) {
        int B=17, S=1<<B;
        vector<int> c(B);
        vector<unsigned char> bad(S);
        for(int i=0;i<(int)nums.size();++i) {
            int m=0;
            for(int b=0;b<B;++b) {
                c[b]+=(nums[i]>>b)&1;
                if(i>=k) c[b]-=(nums[i-k]>>b)&1;
                if(c[b]==k) m|=1<<b;
            }
            if(i>=k-1) {
                if(!m) return -1;
                bad[m]=1;
            }
        }
        for(int b=0;b<B;++b)
            for(int m=0;m<S;++m)
                if(m&(1<<b)) bad[m]|=bad[m^(1<<b)];
        int ans=B;
        for(int y=1;y<S;++y)
            if(!bad[(S-1)^y]) ans=min(ans,__builtin_popcount((unsigned)y));
        return ans;
    }
};
