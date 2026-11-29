impl Solution {
    pub fn count_consistent(nums: Vec<i32>) -> i64 {
        let mut n: i64 = 0;
        let mut top: i64 = 0;
        let mut i: i64 = 0;
        let mut ans: i64 = 0;
        let mut x: i64 = 0;
        let mut right: i64 = 0;
        let mut left: Vec<i64> = Vec::new();
        let mut st: Vec<i64> = Vec::new();
        n = (nums.len() as i64);
        left = vec![(-1i64); (n) as usize];
        st = vec![0i64; (n) as usize];
        top = 0i64;
        i = 0i64;
        while (i < n) {
            x = (nums[(i) as usize] as i64);
            while ((top > 0i64) && (((nums[(st[((top - 1i64)) as usize]) as usize] as i64) & x) == x)) {
                top = (top - 1i64);
            }
            if (top > 0i64) {
                left[(i) as usize] = st[((top - 1i64)) as usize];
            }
            st[(top) as usize] = i;
            top = (top + 1i64);
            i = (i + 1i64);
        }
        top = 0i64;
        ans = 0i64;
        i = (n - 1i64);
        while (i >= 0i64) {
            x = (nums[(i) as usize] as i64);
            while ((top > 0i64) && ((nums[(st[((top - 1i64)) as usize]) as usize] as i64) != x) && (((nums[(st[((top - 1i64)) as usize]) as usize] as i64) & x) == x)) {
                top = (top - 1i64);
            }
            right = n;
            if (top > 0i64) {
                right = st[((top - 1i64)) as usize];
            }
            ans = (ans + ((i - left[(i) as usize]) * (right - i)));
            st[(top) as usize] = i;
            top = (top + 1i64);
            i = (i - 1i64);
        }
        return ans;
    }
}
