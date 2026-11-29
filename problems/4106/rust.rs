impl Solution {
    pub fn find_mismatched_segments(s1: String, s2: String) -> Vec<Vec<String>> {
        let mut n: i64 = 0;
        let mut count: i64 = 0;
        let mut i: i64 = 0;
        let mut j: i64 = 0;
        let mut out: Vec<i64> = Vec::new();
        n = (s1.len() as i64);
        out = vec![0i64; ((2i64 * n)) as usize];
        count = 0i64;
        i = 0i64;
        while (i < n) {
            if ((s1.as_bytes()[(i) as usize] as i64) == (s2.as_bytes()[(i) as usize] as i64)) {
                i = (i + 1i64);
            } else {
                j = (i + 1i64);
                while ((j < n) && ((s1.as_bytes()[(j) as usize] as i64) != (s2.as_bytes()[(j) as usize] as i64))) {
                    j = (j + 1i64);
                }
                out[((2i64 * count)) as usize] = i;
                out[(((2i64 * count) + 1i64)) as usize] = j;
                count = (count + 1i64);
                i = j;
            }
        }
        return (0..(count as usize)).map(|iResult| vec![s1[out[2*iResult] as usize..out[2*iResult+1] as usize].to_string(),s2[out[2*iResult] as usize..out[2*iResult+1] as usize].to_string()]).collect();
    }
}
