impl Solution {
    pub fn can_remove_all(types: Vec<i32>, colors: Vec<i32>, groupSize: Vec<i32>) -> bool {
        let mut n: i64 = 0;
        let mut top: i64 = 0;
        let mut i: i64 = 0;
        let mut t: i64 = 0;
        let mut c: i64 = 0;
        let mut st: Vec<i64> = Vec::new();
        let mut sc: Vec<i64> = Vec::new();
        let mut counts: Vec<i64> = Vec::new();
        n = (types.len() as i64);
        st = vec![0i64; (n) as usize];
        sc = vec![0i64; (n) as usize];
        counts = vec![0i64; (n) as usize];
        top = 0i64;
        i = 0i64;
        while (i < n) {
            t = (types[(i) as usize] as i64);
            c = (colors[(i) as usize] as i64);
            if ((top == 0i64) || (st[((top - 1i64)) as usize] != t) || (sc[((top - 1i64)) as usize] != c)) {
                st[(top) as usize] = t;
                sc[(top) as usize] = c;
                counts[(top) as usize] = 0i64;
                top = (top + 1i64);
            }
            counts[((top - 1i64)) as usize] = (counts[((top - 1i64)) as usize] + 1i64);
            if (counts[((top - 1i64)) as usize] == (groupSize[(t) as usize] as i64)) {
                top = (top - 1i64);
            }
            i = (i + 1i64);
        }
        return (top == 0i64);
    }
}
