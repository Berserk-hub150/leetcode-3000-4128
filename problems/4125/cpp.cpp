class Solution {
public:
    int findMirrorException(vector<int>& nums) {
        unordered_set<long long> values(nums.begin(),nums.end());
        for(int x:nums) {
            string s=to_string(x);
            reverse(s.begin(),s.end());
            if(!values.count(stoll(s))) return x;
        }
        return -1;
    }
};
