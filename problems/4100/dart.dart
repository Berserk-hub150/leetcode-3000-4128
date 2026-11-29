import "dart:math";
class Solution {
    int minActivationCost(List<List<int>> edges, List<int> values) {
        int n = 0;
        int i = 0;
        int ans = 0;
        int x = 0;
        int b = 0;
        int u = 0;
        int v = 0;
        int w = 0;
        List<int> p = [];
        List<int> best = [];
        n = values.length;
        p = List<int>.filled(n, 0);
        best = List<int>.filled(n, 9000000000000000);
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
            if ((p[u] == p[v])) {
                ans = min(ans, w);
            } else {
                if ((p[u] > p[v])) {
                    u = v;
                }
                ans = min(ans, (best[u] + w));
                best[u] = min(best[u], w);
            }
            i = (i + 1);
        }
        if ((ans == 9000000000000000)) {
            return (-1);
        }
        return ans;
    }
}
