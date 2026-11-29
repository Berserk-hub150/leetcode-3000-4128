class Solution {
public:
    vector<long long> earliestActivationTimes(int n, vector<vector<int>>& edges, vector<int>& requiredSignals) {
        using Event=pair<long long,int>;
        vector<vector<pair<int,int>>> g(n);
        for(auto& e:edges) g[e[0]].push_back({e[1],e[2]});
        vector<int> remaining=requiredSignals;
        vector<long long> ans(n,-1);
        priority_queue<Event,vector<Event>,greater<Event>> q;
        ans[0]=0;
        for(auto [v,d]:g[0]) q.push({d,v});
        while(!q.empty()) {
            auto [t,v]=q.top(); q.pop();
            if(ans[v]!=-1 || --remaining[v]!=0) continue;
            ans[v]=t;
            for(auto [w,d]:g[v]) q.push({t+d,w});
        }
        return ans;
    }
};
