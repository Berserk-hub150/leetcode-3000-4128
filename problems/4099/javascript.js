function minOperations(nums, locked, k) {
    let n = 0;
    let inv = 0;
    let i = 0;
    let cnt = 0;
    let mx = 0;
    let start = 0;
    let x = 0;
    let j = 0;
    let bit = [];
    n = nums.length;
    bit = Array((n + 1)).fill(0);
    inv = 0;
    i = (n - 1);
    while ((i >= 0)) {
        x = (nums[i] - 1);
        while ((x > 0)) {
            inv = (inv + bit[x]);
            x = (x - (x & (-x)));
        }
        x = nums[i];
        while ((x <= n)) {
            bit[x] = (bit[x] + 1);
            x = (x + (x & (-x)));
        }
        i = (i - 1);
    }
    cnt = 0;
    mx = 0;
    start = 0;
    i = 0;
    while ((i < n)) {
        mx = Math.max(mx, nums[i]);
        if ((mx === (i + 1))) {
            if ((i > start)) {
                j = start;
                while ((j <= i)) {
                    cnt = (cnt + locked[j]);
                    j = (j + 1);
                }
            }
            start = (i + 1);
        }
        i = (i + 1);
    }
    if ((cnt > k)) {
        return (-1);
    }
    return (cnt + inv);
}
