function minActivationCost(edges: number[][], values: number[]): number {
    let n = 0;
    let i = 0;
    let ans = 0;
    let x = 0;
    let b = 0;
    let u = 0;
    let v = 0;
    let w = 0;
    let p: number[] = [];
    let best: number[] = [];
    n = values.length;
    p = Array(n).fill(0);
    best = Array(n).fill(9000000000000000);
    i = 0;
    while ((i < n)) {
        x = values[i];
        b = 0;
        while ((x > 0)) {
            x = (x & (x - 1));
            b = (1 - b);
        }
        p[i] = b;
        i = (i + 1);
    }
    ans = 9000000000000000;
    i = 0;
    while ((i < edges.length)) {
        u = edges[i][0];
        v = edges[i][1];
        w = edges[i][2];
        if ((p[u] === p[v])) {
            ans = Math.min(ans, w);
        } else {
            if ((p[u] > p[v])) {
                u = v;
            }
            ans = Math.min(ans, (best[u] + w));
            best[u] = Math.min(best[u], w);
        }
        i = (i + 1);
    }
    if ((ans === 9000000000000000)) {
        return (-1);
    }
    return ans;
}
