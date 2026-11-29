class Solution {
public:
    long long minCost(vector<int>& nums) {
        long long even=0, odd=1LL<<60;
        for(int i=1;i+1<(int)nums.size();++i) {
            long long x=nums[i];
            long long nextEven=min(even,odd+x);
            odd=min(odd,even+x);
            even=nextEven;
        }
        return (long long)nums.front()+nums.back()+even;
    }
};
