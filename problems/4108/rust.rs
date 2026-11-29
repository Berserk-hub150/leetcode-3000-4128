impl Solution {
    pub fn min_cost(n: i32, colors: String, edges: Vec<Vec<i32>>) -> i64 {
        let mut i: i64 = 0;
        let mut endIndex: i64 = 0;
        let mut total: i64 = 0;
        let mut mn: i64 = 0;
        let mut u: i64 = 0;
        let mut v: i64 = 0;
        let mut e: i64 = 0;
        let mut head: Vec<i64> = Vec::new();
        let mut to: Vec<i64> = Vec::new();
        let mut nextEdge: Vec<i64> = Vec::new();
        let mut parent: Vec<i64> = Vec::new();
        let mut order: Vec<i64> = Vec::new();
        let mut size: Vec<i64> = Vec::new();
        let mut dp: Vec<i64> = Vec::new();
        head = vec![(-1i64); ((n as i64)) as usize];
        to = vec![0i64; ((2i64 * (edges.len() as i64))) as usize];
        nextEdge = vec![0i64; ((2i64 * (edges.len() as i64))) as usize];
        i = 0i64;
        while (i < (edges.len() as i64)) {
            u = (edges[(i) as usize][(0i64) as usize] as i64);
            v = (edges[(i) as usize][(1i64) as usize] as i64);
            to[((2i64 * i)) as usize] = v;
            nextEdge[((2i64 * i)) as usize] = head[(u) as usize];
            head[(u) as usize] = (2i64 * i);
            to[(((2i64 * i) + 1i64)) as usize] = u;
            nextEdge[(((2i64 * i) + 1i64)) as usize] = head[(v) as usize];
            head[(v) as usize] = ((2i64 * i) + 1i64);
            i = (i + 1i64);
        }
        parent = vec![(-2i64); ((n as i64)) as usize];
        order = vec![0i64; ((n as i64)) as usize];
        parent[(0i64) as usize] = (-1i64);
        endIndex = 1i64;
        i = 0i64;
        while (i < endIndex) {
            u = order[(i) as usize];
            e = head[(u) as usize];
            while (e >= 0i64) {
                v = to[(e) as usize];
                if (parent[(v) as usize] == (-2i64)) {
                    parent[(v) as usize] = u;
                    order[(endIndex) as usize] = v;
                    endIndex = (endIndex + 1i64);
                }
                e = nextEdge[(e) as usize];
            }
            i = (i + 1i64);
        }
        size = vec![1i64; ((n as i64)) as usize];
        dp = vec![0i64; ((n as i64)) as usize];
        total = 0i64;
        mn = 0i64;
        i = ((n as i64) - 1i64);
        while (i >= 0i64) {
            u = order[(i) as usize];
            e = head[(u) as usize];
            while (e >= 0i64) {
                v = to[(e) as usize];
                if (parent[(v) as usize] == u) {
                    size[(u) as usize] = (size[(u) as usize] + size[(v) as usize]);
                    dp[(u) as usize] = (dp[(u) as usize] + std::cmp::min(0i64, dp[(v) as usize]));
                }
                e = nextEdge[(e) as usize];
            }
            if ((colors.as_bytes()[(u) as usize] as i64) == 82i64) {
                total = (total + size[(u) as usize]);
                dp[(u) as usize] = (dp[(u) as usize] - size[(u) as usize]);
            } else {
                dp[(u) as usize] = (dp[(u) as usize] + size[(u) as usize]);
            }
            mn = std::cmp::min(mn, dp[(u) as usize]);
            i = (i - 1i64);
        }
        return (total + mn);
    }
}
