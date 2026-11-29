function earliestActivationTimes(n: number, edges: number[][], requiredSignals: number[]): number[] {
    let m = 0;
    let i = 0;
    let top = 0;
    let u = 0;
    let t = 0;
    let e = 0;
    let time = 0;
    let v = 0;
    let pos = 0;
    let last = 0;
    let lastv = 0;
    let par = 0;
    let child = 0;
    let head: number[] = [];
    let nextEdge: number[] = [];
    let need: number[] = [];
    let out: number[] = [];
    let ht: number[] = [];
    let hv: number[] = [];
    m = edges.length;
    head = Array(n).fill((-1));
    nextEdge = Array(m).fill(0);
    i = 0;
    while ((i < m)) {
        u = edges[i][0];
        nextEdge[i] = head[u];
        head[u] = i;
        i = (i + 1);
    }
    need = Array(n).fill(0);
    i = 0;
    while ((i < n)) {
        need[i] = requiredSignals[i];
        i = (i + 1);
    }
    out = Array(n).fill((-1));
    out[0] = 0;
    ht = Array((m + 1)).fill(0);
    hv = Array((m + 1)).fill(0);
    top = 0;
    u = 0;
    t = 0;
    while ((u >= 0)) {
        e = head[u];
        while ((e >= 0)) {
            time = (t + edges[e][2]);
            v = edges[e][1];
            pos = top;
            top = (top + 1);
            while ((pos > 0)) {
                par = Math.trunc((pos - 1) / 2);
                if ((ht[par] <= time)) {
                    break;
                }
                ht[pos] = ht[par];
                hv[pos] = hv[par];
                pos = par;
            }
            ht[pos] = time;
            hv[pos] = v;
            e = nextEdge[e];
        }
        u = (-1);
        while ((top > 0)) {
            time = ht[0];
            v = hv[0];
            top = (top - 1);
            last = ht[top];
            lastv = hv[top];
            pos = 0;
            while ((((2 * pos) + 1) < top)) {
                child = ((2 * pos) + 1);
                if ((((child + 1) < top) && (ht[(child + 1)] < ht[child]))) {
                    child = (child + 1);
                }
                if ((ht[child] >= last)) {
                    break;
                }
                ht[pos] = ht[child];
                hv[pos] = hv[child];
                pos = child;
            }
            ht[pos] = last;
            hv[pos] = lastv;
            if ((out[v] === (-1))) {
                need[v] = (need[v] - 1);
                if ((need[v] === 0)) {
                    out[v] = time;
                    t = time;
                    u = v;
                    break;
                }
            }
        }
    }
    return out.slice(0,n);
}
