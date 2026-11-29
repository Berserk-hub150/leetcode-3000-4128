function maxScore(parent, op, score) {
    let n = 0;
    let i = 0;
    let endIndex = 0;
    let p = 0;
    let u = 0;
    let v = 0;
    let tot = 0;
    let mn = 0;
    let head = [];
    let nextEdge = [];
    let order = [];
    let dp = [];
    n = parent.length;
    head = Array(n).fill((-1));
    nextEdge = Array(n).fill((-1));
    i = 1;
    while ((i < n)) {
        p = parent[i];
        nextEdge[i] = head[p];
        head[p] = i;
        i = (i + 1);
    }
    order = Array(n).fill(0);
    endIndex = 1;
    i = 0;
    while ((i < endIndex)) {
        u = order[i];
        v = head[u];
        while ((v >= 0)) {
            order[endIndex] = v;
            endIndex = (endIndex + 1);
            v = nextEdge[v];
        }
        i = (i + 1);
    }
    dp = Array(n).fill(0);
    i = (n - 1);
    while ((i >= 0)) {
        u = order[i];
        tot = score[u];
        v = head[u];
        mn = 9000000000000000;
        while ((v >= 0)) {
            tot = (tot + dp[v]);
            mn = Math.min(mn, dp[v]);
            v = nextEdge[v];
        }
        if ((head[u] >= 0)) {
            if ((op[u] === 0)) {
                mn = Math.min(0, mn);
            }
            tot = (tot - mn);
        }
        dp[u] = tot;
        i = (i - 1);
    }
    return dp[0];
}
