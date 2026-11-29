impl Solution {
    pub fn is_palindromic(s: String) -> bool {
        let bytes = s.as_bytes();
        bytes.iter().zip(bytes.iter().rev()).all(|(&a, &b)| a == b.reverse_bits())
    }
}
