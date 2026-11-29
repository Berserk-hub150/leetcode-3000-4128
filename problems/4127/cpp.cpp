class Solution {
public:
    long long maxRevenue(vector<int>& positions, vector<int>& revenue,int gap,long long boost) {
        int n=positions.size();
        vector<pair<long long,long long>> a;
        for(int i=0;i<n;++i) a.push_back({positions[i],revenue[i]});
        sort(a.begin(),a.end());
        vector<long long> x(n),pre(n+1),suf(n+1);
        for(int i=0;i<n;++i) x[i]=a[i].first;
        for(int i=0;i<n;++i) {
            int j=upper_bound(x.begin(),x.begin()+i,x[i]-gap)-x.begin();
            pre[i+1]=max(pre[i],a[i].second+pre[j]);
        }
        for(int i=n-1;i>=0;--i) {
            int j=lower_bound(x.begin()+i+1,x.end(),x[i]+gap)-x.begin();
            suf[i]=max(suf[i+1],a[i].second+suf[j]);
        }
        long long ans=pre[n];
        for(int i=0;i<n;++i) {
            int l=upper_bound(x.begin(),x.begin()+i,x[i]-2LL*gap)-x.begin();
            int r=lower_bound(x.begin()+i+1,x.end(),x[i]+2LL*gap)-x.begin();
            ans=max(ans,pre[l]+a[i].second*boost+suf[r]);
        }
        return ans;
    }
};
