impl Solution {
    pub fn min_activation_cost(edges: Vec<Vec<i32>>, values: Vec<i32>) -> i32 {
        let mut n: i64 = 0;
        let mut i: i64 = 0;
        let mut ans: i64 = 0;
        let mut x: i64 = 0;
        let mut b: i64 = 0;
        let mut u: i64 = 0;
        let mut v: i64 = 0;
        let mut w: i64 = 0;
        let mut p: Vec<i64> = Vec::new();
        let mut best: Vec<i64> = Vec::new();
        n = (values.len() as i64);
        p = vec![0i64; (n) as usize];
        best = vec![9000000000000000i64; (n) as usize];
        i = 0i64;
        while (i < n) {
            x = (values[(i) as usize] as i64);
            b = 0i64;
            while (x > 0i64) {
                x = (x & (x - 1i64));
                b = (1i64 - b);
            }
            p[(i) as usize] = b;
            i = (i + 1i64);
        }
        ans = 9000000000000000i64;
        i = 0i64;
        while (i < (edges.len() as i64)) {
            u = (edges[(i) as usize][(0i64) as usize] as i64);
            v = (edges[(i) as usize][(1i64) as usize] as i64);
            w = (edges[(i) as usize][(2i64) as usize] as i64);
            if (p[(u) as usize] == p[(v) as usize]) {
                ans = std::cmp::min(ans, w);
            } else {
                if (p[(u) as usize] > p[(v) as usize]) {
                    u = v;
                }
                ans = std::cmp::min(ans, (best[(u) as usize] + w));
                best[(u) as usize] = std::cmp::min(best[(u) as usize], w);
            }
            i = (i + 1i64);
        }
        if (ans == 9000000000000000i64) {
            return ((-1i64)) as i32;
        }
        return (ans) as i32;
    }
}
