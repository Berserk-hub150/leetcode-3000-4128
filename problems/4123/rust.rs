impl Solution {
    pub fn min_cost(nums: Vec<i32>) -> i64 {
        let mut n: i64 = 0;
        let mut even: i64 = 0;
        let mut odd: i64 = 0;
        let mut i: i64 = 0;
        let mut x: i64 = 0;
        let mut newEven: i64 = 0;
        n = (nums.len() as i64);
        even = 0i64;
        odd = 9000000000000000i64;
        i = 1i64;
        while ((i + 1i64) < n) {
            x = (nums[(i) as usize] as i64);
            newEven = std::cmp::min(even, (odd + x));
            odd = std::cmp::min(odd, (even + x));
            even = newEven;
            i = (i + 1i64);
        }
        return (((nums[(0i64) as usize] as i64) + (nums[((n - 1i64)) as usize] as i64)) + even);
    }
}
