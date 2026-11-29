impl Solution {
    pub fn min_operations(nums: Vec<i32>) -> i32 {
        let mut n: i64 = 0;
        let mut side: i64 = 0;
        let mut ans: i64 = 0;
        let mut i: i64 = 0;
        let mut top: i64 = 0;
        let mut cost: i64 = 0;
        let mut j: i64 = 0;
        let mut v: i64 = 0;
        let mut x: i64 = 0;
        let mut t: i64 = 0;
        let mut last: i64 = 0;
        let mut pos: i64 = 0;
        let mut child: i64 = 0;
        let mut par: i64 = 0;
        let mut lc: Vec<i64> = Vec::new();
        let mut lh: Vec<i64> = Vec::new();
        let mut rc: Vec<i64> = Vec::new();
        let mut rh: Vec<i64> = Vec::new();
        let mut heap: Vec<i64> = Vec::new();
        n = (nums.len() as i64);
        if (n < 3i64) {
            return ((-1i64)) as i32;
        }
        lc = vec![0i64; (n) as usize];
        lh = vec![0i64; (n) as usize];
        rc = vec![0i64; (n) as usize];
        rh = vec![0i64; (n) as usize];
        heap = vec![0i64; (((2i64 * n) + 2i64)) as usize];
        side = 0i64;
        while (side < 2i64) {
            top = 0i64;
            cost = 0i64;
            i = 0i64;
            while (i < n) {
                j = i;
                if (side == 1i64) {
                    j = ((n - 1i64) - i);
                }
                v = ((nums[(j) as usize] as i64) - i);
                x = std::cmp::max(1i64, v);
                cost = ((cost + x) - v);
                t = 0i64;
                while (t < 2i64) {
                    pos = top;
                    top = (top + 1i64);
                    while (pos > 0i64) {
                        par = ((pos - 1i64) / 2i64);
                        if (heap[(par) as usize] >= x) {
                            break;
                        }
                        heap[(pos) as usize] = heap[(par) as usize];
                        pos = par;
                    }
                    heap[(pos) as usize] = x;
                    t = (t + 1i64);
                }
                cost = ((cost + heap[(0i64) as usize]) - x);
                top = (top - 1i64);
                last = heap[(top) as usize];
                pos = 0i64;
                while (((2i64 * pos) + 1i64) < top) {
                    child = ((2i64 * pos) + 1i64);
                    if (((child + 1i64) < top) && (heap[((child + 1i64)) as usize] > heap[(child) as usize])) {
                        child = (child + 1i64);
                    }
                    if (heap[(child) as usize] <= last) {
                        break;
                    }
                    heap[(pos) as usize] = heap[(child) as usize];
                    pos = child;
                }
                heap[(pos) as usize] = last;
                if (side == 0i64) {
                    lc[(j) as usize] = cost;
                    lh[(j) as usize] = (heap[(0i64) as usize] + i);
                } else {
                    rc[(j) as usize] = cost;
                    rh[(j) as usize] = (heap[(0i64) as usize] + i);
                }
                i = (i + 1i64);
            }
            side = (side + 1i64);
        }
        ans = 9000000000000000i64;
        i = 1i64;
        while ((i + 1i64) < n) {
            ans = std::cmp::min(ans, ((lc[((i - 1i64)) as usize] + rc[((i + 1i64)) as usize]) + std::cmp::max(0i64, ((std::cmp::max(lh[((i - 1i64)) as usize], rh[((i + 1i64)) as usize]) + 1i64) - (nums[(i) as usize] as i64)))));
            i = (i + 1i64);
        }
        return (ans) as i32;
    }
}
