impl Solution {
    pub fn count_special_integers(nums: Vec<i32>) -> i32 {
        let mut counts = [0; 101];
        for i in 0..nums.len() {
            if i == 0 || nums[i] != nums[i-1] { counts[nums[i] as usize] += 1; }
        }
        counts.iter().filter(|&&c| c == 1).count() as i32
    }
}
