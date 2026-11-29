int countDominantElements(int* nums, int numsSize) {
    int n = numsSize;
    if (n == 1) return 1;
    int ans = (nums[0] >= nums[1]) + (nums[n-1] >= nums[n-2]);
    for (int i = 1; i < n-1; ++i)
        ans += 2LL*nums[i] >= (long long)nums[i-1]+nums[i+1];
    return ans;
}
