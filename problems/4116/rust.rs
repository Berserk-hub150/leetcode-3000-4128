impl Solution {
    pub fn assign_umbrella(rain: Vec<i32>) -> Vec<String> {
        let mut n: i64 = 0;
        let mut a: i64 = 0;
        let mut b: i64 = 0;
        let mut i: i64 = 0;
        let mut out: Vec<i64> = Vec::new();
        n = (rain.len() as i64);
        out = vec![0i64; (n) as usize];
        a = 0i64;
        b = 0i64;
        i = 0i64;
        while (i < n) {
            if ((rain[(i) as usize] as i64) == 0i64) {
                out[(i) as usize] = 0i64;
            } else {
                if ((a <= b) && ((i + 1i64) < n) && ((rain[((i + 1i64)) as usize] as i64) == 1i64)) {
                    out[(i) as usize] = 1i64;
                    a = (a + 1i64);
                } else {
                    out[(i) as usize] = 2i64;
                    b = (b + 1i64);
                }
            }
            i = (i + 1i64);
        }
        return (0..(n as usize)).map(|iResult| ["None","Alice","Bob"][out[iResult] as usize].to_string()).collect();
    }
}
