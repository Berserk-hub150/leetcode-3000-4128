import "dart:math";
class Solution {
    int maxScore(List<int> parent, List<int> op, List<int> score) {
        int n = 0;
        int i = 0;
        int endIndex = 0;
        int p = 0;
        int u = 0;
        int v = 0;
        int tot = 0;
        int mn = 0;
        List<int> head = [];
        List<int> nextEdge = [];
        List<int> order = [];
        List<int> dp = [];
        n = parent.length;
        head = List<int>.filled(n, (-1));
        nextEdge = List<int>.filled(n, (-1));
        i = 1;
        while ((i < n)) {
            p = parent[i];
            nextEdge[i] = head[p];
            head[p] = i;
            i = (i + 1);
        }
        order = List<int>.filled(n, 0);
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
        dp = List<int>.filled(n, 0);
        i = (n - 1);
        while ((i >= 0)) {
            u = order[i];
            tot = score[u];
            v = head[u];
            mn = 9000000000000000;
            while ((v >= 0)) {
                tot = (tot + dp[v]);
                mn = min(mn, dp[v]);
                v = nextEdge[v];
            }
            if ((head[u] >= 0)) {
                if ((op[u] == 0)) {
                    mn = min(0, mn);
                }
                tot = (tot - mn);
            }
            dp[u] = tot;
            i = (i - 1);
        }
        return dp[0];
    }
}
