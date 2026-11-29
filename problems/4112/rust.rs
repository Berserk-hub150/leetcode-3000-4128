impl Solution {
    pub fn max_score(parent: Vec<i32>, op: Vec<i32>, score: Vec<i32>) -> i32 {
        let mut n: i64 = 0;
        let mut i: i64 = 0;
        let mut endIndex: i64 = 0;
        let mut p: i64 = 0;
        let mut u: i64 = 0;
        let mut v: i64 = 0;
        let mut tot: i64 = 0;
        let mut mn: i64 = 0;
        let mut head: Vec<i64> = Vec::new();
        let mut nextEdge: Vec<i64> = Vec::new();
        let mut order: Vec<i64> = Vec::new();
        let mut dp: Vec<i64> = Vec::new();
        n = (parent.len() as i64);
        head = vec![(-1i64); (n) as usize];
        nextEdge = vec![(-1i64); (n) as usize];
        i = 1i64;
        while (i < n) {
            p = (parent[(i) as usize] as i64);
            nextEdge[(i) as usize] = head[(p) as usize];
            head[(p) as usize] = i;
            i = (i + 1i64);
        }
        order = vec![0i64; (n) as usize];
        endIndex = 1i64;
        i = 0i64;
        while (i < endIndex) {
            u = order[(i) as usize];
            v = head[(u) as usize];
            while (v >= 0i64) {
                order[(endIndex) as usize] = v;
                endIndex = (endIndex + 1i64);
                v = nextEdge[(v) as usize];
            }
            i = (i + 1i64);
        }
        dp = vec![0i64; (n) as usize];
        i = (n - 1i64);
        while (i >= 0i64) {
            u = order[(i) as usize];
            tot = (score[(u) as usize] as i64);
            v = head[(u) as usize];
            mn = 9000000000000000i64;
            while (v >= 0i64) {
                tot = (tot + dp[(v) as usize]);
                mn = std::cmp::min(mn, dp[(v) as usize]);
                v = nextEdge[(v) as usize];
            }
            if (head[(u) as usize] >= 0i64) {
                if ((op[(u) as usize] as i64) == 0i64) {
                    mn = std::cmp::min(0i64, mn);
                }
                tot = (tot - mn);
            }
            dp[(u) as usize] = tot;
            i = (i - 1i64);
        }
        return (dp[(0i64) as usize]) as i32;
    }
}
