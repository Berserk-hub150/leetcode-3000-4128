impl Solution {
    pub fn count_consistent(nums: Vec<i32>) -> i32 {
        let mut n: i64 = 0;
        let mut ans: i64 = 0;
        let mut i: i64 = 0;
        let mut a: i64 = 0;
        let mut b: i64 = 0;
        let mut j: i64 = 0;
        n = (nums.len() as i64);
        ans = 0i64;
        i = 0i64;
        while (i < n) {
            a = (nums[(i) as usize] as i64);
            b = a;
            j = i;
            while (j < n) {
                a = (a & (nums[(j) as usize] as i64));
                b = std::cmp::min(b, (nums[(j) as usize] as i64));
                if (a == b) {
                    ans = (ans + 1i64);
                }
                j = (j + 1i64);
            }
            i = (i + 1i64);
        }
        return (ans) as i32;
    }
}
