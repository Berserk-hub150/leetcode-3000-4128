function minCost(n: number, colors: string, edges: number[][]): number {
    let i = 0;
    let endIndex = 0;
    let total = 0;
    let mn = 0;
    let u = 0;
    let v = 0;
    let e = 0;
    let head: number[] = [];
    let to: number[] = [];
    let nextEdge: number[] = [];
    let parent: number[] = [];
    let order: number[] = [];
    let size: number[] = [];
    let dp: number[] = [];
    head = Array(n).fill((-1));
    to = Array((2 * edges.length)).fill(0);
    nextEdge = Array((2 * edges.length)).fill(0);
    i = 0;
    while ((i < edges.length)) {
        u = edges[i][0];
        v = edges[i][1];
        to[(2 * i)] = v;
        nextEdge[(2 * i)] = head[u];
        head[u] = (2 * i);
        to[((2 * i) + 1)] = u;
        nextEdge[((2 * i) + 1)] = head[v];
        head[v] = ((2 * i) + 1);
        i = (i + 1);
    }
    parent = Array(n).fill((-2));
    order = Array(n).fill(0);
    parent[0] = (-1);
    endIndex = 1;
    i = 0;
    while ((i < endIndex)) {
        u = order[i];
        e = head[u];
        while ((e >= 0)) {
            v = to[e];
            if ((parent[v] === (-2))) {
                parent[v] = u;
                order[endIndex] = v;
                endIndex = (endIndex + 1);
            }
            e = nextEdge[e];
        }
        i = (i + 1);
    }
    size = Array(n).fill(1);
    dp = Array(n).fill(0);
    total = 0;
    mn = 0;
    i = (n - 1);
    while ((i >= 0)) {
        u = order[i];
        e = head[u];
        while ((e >= 0)) {
            v = to[e];
            if ((parent[v] === u)) {
                size[u] = (size[u] + size[v]);
                dp[u] = (dp[u] + Math.min(0, dp[v]));
            }
            e = nextEdge[e];
        }
        if ((colors.charCodeAt(u) === 82)) {
            total = (total + size[u]);
            dp[u] = (dp[u] - size[u]);
        } else {
            dp[u] = (dp[u] + size[u]);
        }
        mn = Math.min(mn, dp[u]);
        i = (i - 1);
    }
    return (total + mn);
}
