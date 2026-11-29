impl Solution {
    pub fn count_dominant_elements(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        if n == 1 { return 1; }
        let mut ans = (nums[0] >= nums[1]) as i32 + (nums[n-1] >= nums[n-2]) as i32;
        for w in nums.windows(3) {
            if 2*(w[1] as i64) >= w[0] as i64 + w[2] as i64 { ans += 1; }
        }
        ans
    }
}
