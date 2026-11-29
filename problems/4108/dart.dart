import "dart:math";
class Solution {
    int minCost(int n, String colors, List<List<int>> edges) {
        int i = 0;
        int endIndex = 0;
        int total = 0;
        int mn = 0;
        int u = 0;
        int v = 0;
        int e = 0;
        List<int> head = [];
        List<int> to = [];
        List<int> nextEdge = [];
        List<int> parent = [];
        List<int> order = [];
        List<int> size = [];
        List<int> dp = [];
        head = List<int>.filled(n, (-1));
        to = List<int>.filled((2 * edges.length), 0);
        nextEdge = List<int>.filled((2 * edges.length), 0);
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
        parent = List<int>.filled(n, (-2));
        order = List<int>.filled(n, 0);
        parent[0] = (-1);
        endIndex = 1;
        i = 0;
        while ((i < endIndex)) {
            u = order[i];
            e = head[u];
            while ((e >= 0)) {
                v = to[e];
                if ((parent[v] == (-2))) {
                    parent[v] = u;
                    order[endIndex] = v;
                    endIndex = (endIndex + 1);
                }
                e = nextEdge[e];
            }
            i = (i + 1);
        }
        size = List<int>.filled(n, 1);
        dp = List<int>.filled(n, 0);
        total = 0;
        mn = 0;
        i = (n - 1);
        while ((i >= 0)) {
            u = order[i];
            e = head[u];
            while ((e >= 0)) {
                v = to[e];
                if ((parent[v] == u)) {
                    size[u] = (size[u] + size[v]);
                    dp[u] = (dp[u] + min(0, dp[v]));
                }
                e = nextEdge[e];
            }
            if ((colors.codeUnitAt(u) == 82)) {
                total = (total + size[u]);
                dp[u] = (dp[u] - size[u]);
            } else {
                dp[u] = (dp[u] + size[u]);
            }
            mn = min(mn, dp[u]);
            i = (i - 1);
        }
        return (total + mn);
    }
}
