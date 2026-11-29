function maxDifference(nums) {
    let n = 0;
    let next1 = 0;
    let next2 = 0;
    let i = 0;
    let x = 0;
    let v = 0;
    let s = 0;
    let t = 0;
    n = nums.length;
    next1 = 0;
    next2 = 0;
    i = (n - 1);
    while ((i >= 0)) {
        x = nums[i];
        v = (x + next1);
        if (((x % 3) === 0)) {
            v = (x - next1);
        }
        if (((i + 1) < n)) {
            s = (x + nums[(i + 1)]);
            t = (s + next2);
            if (((s % 3) === 0)) {
                t = (s - next2);
            }
            v = Math.max(v, t);
        }
        next2 = next1;
        next1 = v;
        i = (i - 1);
    }
    return next1;
}
