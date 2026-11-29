class Solution {
    using ll = long long;
    vector<pair<ll,ll>> fit(const vector<int>& a) {
        priority_queue<ll> q;
        vector<pair<ll,ll>> out;
        ll cost = 0;
        for (int i = 0; i < (int)a.size(); ++i) {
            ll b = (ll)a[i] - i, x = max(1LL,b);
            cost += x-b;
            q.push(x); q.push(x);
            cost += q.top()-x; q.pop();
            out.push_back({cost,q.top()+i});
        }
        return out;
    }
public:
    int minOperations(vector<int>& nums) {
        int n = nums.size();
        if (n < 3) return -1;
        auto l=fit(nums);
        vector<int> rev(nums.rbegin(),nums.rend());
        auto r=fit(rev);
        ll ans=LLONG_MAX;
        for(int i=1;i+1<n;++i) {
            auto [lc,lh]=l[i-1];
            auto [rc,rh]=r[n-i-2];
            ans=min(ans,lc+rc+max(0LL,max(lh,rh)+1-nums[i]));
        }
        return (int)ans;
    }
};
