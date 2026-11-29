var peakValleyDifference = function(nums) {
    let ans = 0;
    for (let i = 1; i + 1 < nums.length; i++) {
        const a = nums[i-1], b = nums[i], c = nums[i+1];
        if (a < b && b > c) ans += b;
        else if (a > b && b < c) ans -= b;
    }
    return ans;
};
