function countConsistent(nums) {
    let n = 0;
    let top = 0;
    let i = 0;
    let ans = 0;
    let x = 0;
    let right = 0;
    let left = [];
    let st = [];
    n = nums.length;
    left = Array(n).fill((-1));
    st = Array(n).fill(0);
    top = 0;
    i = 0;
    while ((i < n)) {
        x = nums[i];
        while (((top > 0) && ((nums[st[(top - 1)]] & x) === x))) {
            top = (top - 1);
        }
        if ((top > 0)) {
            left[i] = st[(top - 1)];
        }
        st[top] = i;
        top = (top + 1);
        i = (i + 1);
    }
    top = 0;
    ans = 0;
    i = (n - 1);
    while ((i >= 0)) {
        x = nums[i];
        while (((top > 0) && (nums[st[(top - 1)]] !== x) && ((nums[st[(top - 1)]] & x) === x))) {
            top = (top - 1);
        }
        right = n;
        if ((top > 0)) {
            right = st[(top - 1)];
        }
        ans = (ans + ((i - left[i]) * (right - i)));
        st[top] = i;
        top = (top + 1);
        i = (i - 1);
    }
    return ans;
}
