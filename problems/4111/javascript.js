function countConsistent(nums) {
    let n = 0;
    let ans = 0;
    let i = 0;
    let a = 0;
    let b = 0;
    let j = 0;
    n = nums.length;
    ans = 0;
    i = 0;
    while ((i < n)) {
        a = nums[i];
        b = a;
        j = i;
        while ((j < n)) {
            a = (a & nums[j]);
            b = Math.min(b, nums[j]);
            if ((a === b)) {
                ans = (ans + 1);
            }
            j = (j + 1);
        }
        i = (i + 1);
    }
    return ans;
}
