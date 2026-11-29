#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
long long* earliestActivationTimes(int n, int** edges, int edgesSize, int* edgesColSize, int* requiredSignals, int requiredSignalsSize, int* returnSize) {
    long long m = 0;
    long long i = 0;
    long long top = 0;
    long long u = 0;
    long long t = 0;
    long long e = 0;
    long long time = 0;
    long long v = 0;
    long long pos = 0;
    long long last = 0;
    long long lastv = 0;
    long long par = 0;
    long long child = 0;
    long long* head = NULL;
    long long* nextEdge = NULL;
    long long* need = NULL;
    long long* out = NULL;
    long long* ht = NULL;
    long long* hv = NULL;
    m = edgesSize;
    head = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) head[fill] = (-1LL);
    nextEdge = (long long*)malloc((size_t)(m) * sizeof(long long));
    for (long long fill = 0; fill < m; ++fill) nextEdge[fill] = 0LL;
    i = 0LL;
    while ((i < m)) {
        u = edges[i][0LL];
        nextEdge[i] = head[u];
        head[u] = i;
        i = (i + 1LL);
    }
    need = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) need[fill] = 0LL;
    i = 0LL;
    while ((i < n)) {
        need[i] = requiredSignals[i];
        i = (i + 1LL);
    }
    out = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) out[fill] = (-1LL);
    out[0LL] = 0LL;
    ht = (long long*)malloc((size_t)((m + 1LL)) * sizeof(long long));
    for (long long fill = 0; fill < (m + 1LL); ++fill) ht[fill] = 0LL;
    hv = (long long*)malloc((size_t)((m + 1LL)) * sizeof(long long));
    for (long long fill = 0; fill < (m + 1LL); ++fill) hv[fill] = 0LL;
    top = 0LL;
    u = 0LL;
    t = 0LL;
    while ((u >= 0LL)) {
        e = head[u];
        while ((e >= 0LL)) {
            time = (t + edges[e][2LL]);
            v = edges[e][1LL];
            pos = top;
            top = (top + 1LL);
            while ((pos > 0LL)) {
                par = ((pos - 1LL) / 2LL);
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
        u = (-1LL);
        while ((top > 0LL)) {
            time = ht[0LL];
            v = hv[0LL];
            top = (top - 1LL);
            last = ht[top];
            lastv = hv[top];
            pos = 0LL;
            while ((((2LL * pos) + 1LL) < top)) {
                child = ((2LL * pos) + 1LL);
                if ((((child + 1LL) < top) && (ht[(child + 1LL)] < ht[child]))) {
                    child = (child + 1LL);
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
            if ((out[v] == (-1LL))) {
                need[v] = (need[v] - 1LL);
                if ((need[v] == 0LL)) {
                    out[v] = time;
                    t = time;
                    u = v;
                    break;
                }
            }
        }
    }
    *returnSize = (int)n;
    long long* result = malloc((size_t)n * sizeof(*result));
    for (long long iResult=0; iResult<n; ++iResult) {
        result[iResult] = out[iResult];
    }
    free(head);
    free(nextEdge);
    free(need);
    free(out);
    free(ht);
    free(hv);
    return result;
}
