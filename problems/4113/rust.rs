impl Solution {
    pub fn max_difference(nums: Vec<i32>) -> i64 {
        let mut n: i64 = 0;
        let mut next1: i64 = 0;
        let mut next2: i64 = 0;
        let mut i: i64 = 0;
        let mut x: i64 = 0;
        let mut v: i64 = 0;
        let mut s: i64 = 0;
        let mut t: i64 = 0;
        n = (nums.len() as i64);
        next1 = 0i64;
        next2 = 0i64;
        i = (n - 1i64);
        while (i >= 0i64) {
            x = (nums[(i) as usize] as i64);
            v = (x + next1);
            if ((x % 3i64) == 0i64) {
                v = (x - next1);
            }
            if ((i + 1i64) < n) {
                s = (x + (nums[((i + 1i64)) as usize] as i64));
                t = (s + next2);
                if ((s % 3i64) == 0i64) {
                    t = (s - next2);
                }
                v = std::cmp::max(v, t);
            }
            next2 = next1;
            next1 = v;
            i = (i - 1i64);
        }
        return next1;
    }
}
