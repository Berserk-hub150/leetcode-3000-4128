impl Solution {
    pub fn min_cost(nums: Vec<i32>) -> i64 {
        let mut n: i64 = 0;
        let mut ans: i64 = 0;
        let mut l: i64 = 0;
        let mut r: i64 = 0;
        let mut x: i64 = 0;
        n = (nums.len() as i64);
        ans = 9000000000000000i64;
        l = 0i64;
        r = 0i64;
        while (r < n) {
            x = (nums[(r) as usize] as i64);
            if ((r == (n - 1i64)) || (x != (nums[((r + 1i64)) as usize] as i64))) {
                if ((r > 0i64) && (l < (n - 1i64))) {
                    ans = std::cmp::min(ans, ((((l + n) - r) - 1i64) * x));
                }
                l = (r + 1i64);
            }
            r = (r + 1i64);
        }
        return ans;
    }
}
