#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
long long minCost(int n, char* colors, int** edges, int edgesSize, int* edgesColSize) {
    long long i = 0;
    long long endIndex = 0;
    long long total = 0;
    long long mn = 0;
    long long u = 0;
    long long v = 0;
    long long e = 0;
    long long* head = NULL;
    long long* to = NULL;
    long long* nextEdge = NULL;
    long long* parent = NULL;
    long long* order = NULL;
    long long* size = NULL;
    long long* dp = NULL;
    head = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) head[fill] = (-1LL);
    to = (long long*)malloc((size_t)((2LL * edgesSize)) * sizeof(long long));
    for (long long fill = 0; fill < (2LL * edgesSize); ++fill) to[fill] = 0LL;
    nextEdge = (long long*)malloc((size_t)((2LL * edgesSize)) * sizeof(long long));
    for (long long fill = 0; fill < (2LL * edgesSize); ++fill) nextEdge[fill] = 0LL;
    i = 0LL;
    while ((i < edgesSize)) {
        u = edges[i][0LL];
        v = edges[i][1LL];
        to[(2LL * i)] = v;
        nextEdge[(2LL * i)] = head[u];
        head[u] = (2LL * i);
        to[((2LL * i) + 1LL)] = u;
        nextEdge[((2LL * i) + 1LL)] = head[v];
        head[v] = ((2LL * i) + 1LL);
        i = (i + 1LL);
    }
    parent = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) parent[fill] = (-2LL);
    order = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) order[fill] = 0LL;
    parent[0LL] = (-1LL);
    endIndex = 1LL;
    i = 0LL;
    while ((i < endIndex)) {
        u = order[i];
        e = head[u];
        while ((e >= 0LL)) {
            v = to[e];
            if ((parent[v] == (-2LL))) {
                parent[v] = u;
                order[endIndex] = v;
                endIndex = (endIndex + 1LL);
            }
            e = nextEdge[e];
        }
        i = (i + 1LL);
    }
    size = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) size[fill] = 1LL;
    dp = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) dp[fill] = 0LL;
    total = 0LL;
    mn = 0LL;
    i = (n - 1LL);
    while ((i >= 0LL)) {
        u = order[i];
        e = head[u];
        while ((e >= 0LL)) {
            v = to[e];
            if ((parent[v] == u)) {
                size[u] = (size[u] + size[v]);
                dp[u] = (dp[u] + MIN(0LL, dp[v]));
            }
            e = nextEdge[e];
        }
        if ((((unsigned char)colors[u]) == 82LL)) {
            total = (total + size[u]);
            dp[u] = (dp[u] - size[u]);
        } else {
            dp[u] = (dp[u] + size[u]);
        }
        mn = MIN(mn, dp[u]);
        i = (i - 1LL);
    }
    {
        long long result = (long long)((total + mn));
        free(head);
        free(to);
        free(nextEdge);
        free(parent);
        free(order);
        free(size);
        free(dp);
        return result;
    }
}
