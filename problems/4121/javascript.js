function minCost(nums) {
    let n = 0;
    let ans = 0;
    let l = 0;
    let r = 0;
    let x = 0;
    n = nums.length;
    ans = 9000000000000000;
    l = 0;
    r = 0;
    while ((r < n)) {
        x = nums[r];
        if (((r === (n - 1)) || (x !== nums[(r + 1)]))) {
            if (((r > 0) && (l < (n - 1)))) {
                ans = Math.min(ans, ((((l + n) - r) - 1) * x));
            }
            l = (r + 1);
        }
        r = (r + 1);
    }
    return ans;
}
