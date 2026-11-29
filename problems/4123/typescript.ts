function minCost(nums: number[]): number {
    let n = 0;
    let even = 0;
    let odd = 0;
    let i = 0;
    let x = 0;
    let newEven = 0;
    n = nums.length;
    even = 0;
    odd = 9000000000000000;
    i = 1;
    while (((i + 1) < n)) {
        x = nums[i];
        newEven = Math.min(even, (odd + x));
        odd = Math.min(odd, (even + x));
        even = newEven;
        i = (i + 1);
    }
    return ((nums[0] + nums[(n - 1)]) + even);
}
