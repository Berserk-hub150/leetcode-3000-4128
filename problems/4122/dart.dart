import "dart:math";
class Solution {
    List<int> earliestActivationTimes(int n, List<List<int>> edges, List<int> requiredSignals) {
        int m = 0;
        int i = 0;
        int top = 0;
        int u = 0;
        int t = 0;
        int e = 0;
        int time = 0;
        int v = 0;
        int pos = 0;
        int last = 0;
        int lastv = 0;
        int par = 0;
        int child = 0;
        List<int> head = [];
        List<int> nextEdge = [];
        List<int> need = [];
        List<int> out = [];
        List<int> ht = [];
        List<int> hv = [];
        m = edges.length;
        head = List<int>.filled(n, (-1));
        nextEdge = List<int>.filled(m, 0);
        i = 0;
        while ((i < m)) {
            u = edges[i][0];
            nextEdge[i] = head[u];
            head[u] = i;
            i = (i + 1);
        }
        need = List<int>.filled(n, 0);
        i = 0;
        while ((i < n)) {
            need[i] = requiredSignals[i];
            i = (i + 1);
        }
        out = List<int>.filled(n, (-1));
        out[0] = 0;
        ht = List<int>.filled((m + 1), 0);
        hv = List<int>.filled((m + 1), 0);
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
                    par = ((pos - 1) ~/ 2);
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
                if ((out[v] == (-1))) {
                    need[v] = (need[v] - 1);
                    if ((need[v] == 0)) {
                        out[v] = time;
                        t = time;
                        u = v;
                        break;
                    }
                }
            }
        }
        return out.sublist(0,n);
    }
}
