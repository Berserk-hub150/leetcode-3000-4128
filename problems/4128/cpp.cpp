class Solution {
public:
    vector<long long> rangeWeightedSum(vector<int>& nums,vector<vector<int>>& queries) {
        int n=nums.size();
        vector<long long> a(nums.begin(),nums.end()),s(n+1),w(n+1),ans;
        auto add=[&](int i,long long d) {
            long long wd=(i+1LL)*d;
            for(++i;i<=n;i+=i&-i) { s[i]+=d; w[i]+=wd; }
        };
        auto prefix=[&](int i) {
            pair<long long,long long> t{0,0};
            for(;i;i-=i&-i) { t.first+=s[i]; t.second+=w[i]; }
            return t;
        };
        for(int i=0;i<n;++i) add(i,a[i]);
        for(auto& q:queries) {
            int l=q[1],r=q[2];
            if(q[0]==1) { add(l,r-a[l]); a[l]=r; }
            else {
                auto [p1,w1]=prefix(l);
                auto [p2,w2]=prefix(r+1);
                ans.push_back(w2-w1-l*(p2-p1));
            }
        }
        return ans;
    }
};
