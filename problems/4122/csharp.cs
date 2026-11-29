public class Solution {
    public long[] EarliestActivationTimes(int n, int[][] edges, int[] requiredSignals) {
        long m = 0;
        long i = 0;
        long top = 0;
        long u = 0;
        long t = 0;
        long e = 0;
        long time = 0;
        long v = 0;
        long pos = 0;
        long last = 0;
        long lastv = 0;
        long par = 0;
        long child = 0;
        long[] head = null;
        long[] nextEdge = null;
        long[] need = null;
        long[] out = null;
        long[] ht = null;
        long[] hv = null;
        m = edges.Length;
        head = new long[(int)(n)];
        System.Array.Fill(head, (-1L));
        nextEdge = new long[(int)(m)];
        System.Array.Fill(nextEdge, 0L);
        i = 0L;
        while ((i < m)) {
            u = edges[(int)(i)][(int)(0L)];
            nextEdge[(int)(i)] = head[(int)(u)];
            head[(int)(u)] = i;
            i = (i + 1L);
        }
        need = new long[(int)(n)];
        System.Array.Fill(need, 0L);
        i = 0L;
        while ((i < n)) {
            need[(int)(i)] = requiredSignals[(int)(i)];
            i = (i + 1L);
        }
        out = new long[(int)(n)];
        System.Array.Fill(out, (-1L));
        out[(int)(0L)] = 0L;
        ht = new long[(int)((m + 1L))];
        System.Array.Fill(ht, 0L);
        hv = new long[(int)((m + 1L))];
        System.Array.Fill(hv, 0L);
        top = 0L;
        u = 0L;
        t = 0L;
        while ((u >= 0L)) {
            e = head[(int)(u)];
            while ((e >= 0L)) {
                time = (t + edges[(int)(e)][(int)(2L)]);
                v = edges[(int)(e)][(int)(1L)];
                pos = top;
                top = (top + 1L);
                while ((pos > 0L)) {
                    par = ((pos - 1L) / 2L);
                    if ((ht[(int)(par)] <= time)) {
                        break;
                    }
                    ht[(int)(pos)] = ht[(int)(par)];
                    hv[(int)(pos)] = hv[(int)(par)];
                    pos = par;
                }
                ht[(int)(pos)] = time;
                hv[(int)(pos)] = v;
                e = nextEdge[(int)(e)];
            }
            u = (-1L);
            while ((top > 0L)) {
                time = ht[(int)(0L)];
                v = hv[(int)(0L)];
                top = (top - 1L);
                last = ht[(int)(top)];
                lastv = hv[(int)(top)];
                pos = 0L;
                while ((((2L * pos) + 1L) < top)) {
                    child = ((2L * pos) + 1L);
                    if ((((child + 1L) < top) && (ht[(int)((child + 1L))] < ht[(int)(child)]))) {
                        child = (child + 1L);
                    }
                    if ((ht[(int)(child)] >= last)) {
                        break;
                    }
                    ht[(int)(pos)] = ht[(int)(child)];
                    hv[(int)(pos)] = hv[(int)(child)];
                    pos = child;
                }
                ht[(int)(pos)] = last;
                hv[(int)(pos)] = lastv;
                if ((out[(int)(v)] == (-1L))) {
                    need[(int)(v)] = (need[(int)(v)] - 1L);
                    if ((need[(int)(v)] == 0L)) {
                        out[(int)(v)] = time;
                        t = time;
                        u = v;
                        break;
                    }
                }
            }
        }
        long[] result = new long[(int)n];
        for (int iResult=0; iResult<n; ++iResult) result[iResult] = out[iResult];
        return result;
    }
}
