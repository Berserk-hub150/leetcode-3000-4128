var countDominantElements = function(nums) {
    const n = nums.length;
    if (n === 1) return 1;
    let ans = Number(nums[0] >= nums[1]) + Number(nums[n-1] >= nums[n-2]);
    for (let i = 1; i < n-1; i++)
        if (2*nums[i] >= nums[i-1]+nums[i+1]) ans++;
    return ans;
};
