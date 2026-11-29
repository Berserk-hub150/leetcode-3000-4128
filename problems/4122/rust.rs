impl Solution {
    pub fn earliest_activation_times(n: i32, edges: Vec<Vec<i32>>, requiredSignals: Vec<i32>) -> Vec<i64> {
        let mut m: i64 = 0;
        let mut i: i64 = 0;
        let mut top: i64 = 0;
        let mut u: i64 = 0;
        let mut t: i64 = 0;
        let mut e: i64 = 0;
        let mut time: i64 = 0;
        let mut v: i64 = 0;
        let mut pos: i64 = 0;
        let mut last: i64 = 0;
        let mut lastv: i64 = 0;
        let mut par: i64 = 0;
        let mut child: i64 = 0;
        let mut head: Vec<i64> = Vec::new();
        let mut nextEdge: Vec<i64> = Vec::new();
        let mut need: Vec<i64> = Vec::new();
        let mut out: Vec<i64> = Vec::new();
        let mut ht: Vec<i64> = Vec::new();
        let mut hv: Vec<i64> = Vec::new();
        m = (edges.len() as i64);
        head = vec![(-1i64); ((n as i64)) as usize];
        nextEdge = vec![0i64; (m) as usize];
        i = 0i64;
        while (i < m) {
            u = (edges[(i) as usize][(0i64) as usize] as i64);
            nextEdge[(i) as usize] = head[(u) as usize];
            head[(u) as usize] = i;
            i = (i + 1i64);
        }
        need = vec![0i64; ((n as i64)) as usize];
        i = 0i64;
        while (i < (n as i64)) {
            need[(i) as usize] = (requiredSignals[(i) as usize] as i64);
            i = (i + 1i64);
        }
        out = vec![(-1i64); ((n as i64)) as usize];
        out[(0i64) as usize] = 0i64;
        ht = vec![0i64; ((m + 1i64)) as usize];
        hv = vec![0i64; ((m + 1i64)) as usize];
        top = 0i64;
        u = 0i64;
        t = 0i64;
        while (u >= 0i64) {
            e = head[(u) as usize];
            while (e >= 0i64) {
                time = (t + (edges[(e) as usize][(2i64) as usize] as i64));
                v = (edges[(e) as usize][(1i64) as usize] as i64);
                pos = top;
                top = (top + 1i64);
                while (pos > 0i64) {
                    par = ((pos - 1i64) / 2i64);
                    if (ht[(par) as usize] <= time) {
                        break;
                    }
                    ht[(pos) as usize] = ht[(par) as usize];
                    hv[(pos) as usize] = hv[(par) as usize];
                    pos = par;
                }
                ht[(pos) as usize] = time;
                hv[(pos) as usize] = v;
                e = nextEdge[(e) as usize];
            }
            u = (-1i64);
            while (top > 0i64) {
                time = ht[(0i64) as usize];
                v = hv[(0i64) as usize];
                top = (top - 1i64);
                last = ht[(top) as usize];
                lastv = hv[(top) as usize];
                pos = 0i64;
                while (((2i64 * pos) + 1i64) < top) {
                    child = ((2i64 * pos) + 1i64);
                    if (((child + 1i64) < top) && (ht[((child + 1i64)) as usize] < ht[(child) as usize])) {
                        child = (child + 1i64);
                    }
                    if (ht[(child) as usize] >= last) {
                        break;
                    }
                    ht[(pos) as usize] = ht[(child) as usize];
                    hv[(pos) as usize] = hv[(child) as usize];
                    pos = child;
                }
                ht[(pos) as usize] = last;
                hv[(pos) as usize] = lastv;
                if (out[(v) as usize] == (-1i64)) {
                    need[(v) as usize] = (need[(v) as usize] - 1i64);
                    if (need[(v) as usize] == 0i64) {
                        out[(v) as usize] = time;
                        t = time;
                        u = v;
                        break;
                    }
                }
            }
        }
        return (0..((n as i64) as usize)).map(|iResult| out[iResult]).collect();
    }
}
