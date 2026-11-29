#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int maxScore(int* parent, int parentSize, int* op, int opSize, int* score, int scoreSize) {
    long long n = 0;
    long long i = 0;
    long long endIndex = 0;
    long long p = 0;
    long long u = 0;
    long long v = 0;
    long long tot = 0;
    long long mn = 0;
    long long* head = NULL;
    long long* nextEdge = NULL;
    long long* order = NULL;
    long long* dp = NULL;
    n = parentSize;
    head = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) head[fill] = (-1LL);
    nextEdge = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) nextEdge[fill] = (-1LL);
    i = 1LL;
    while ((i < n)) {
        p = parent[i];
        nextEdge[i] = head[p];
        head[p] = i;
        i = (i + 1LL);
    }
    order = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) order[fill] = 0LL;
    endIndex = 1LL;
    i = 0LL;
    while ((i < endIndex)) {
        u = order[i];
        v = head[u];
        while ((v >= 0LL)) {
            order[endIndex] = v;
            endIndex = (endIndex + 1LL);
            v = nextEdge[v];
        }
        i = (i + 1LL);
    }
    dp = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) dp[fill] = 0LL;
    i = (n - 1LL);
    while ((i >= 0LL)) {
        u = order[i];
        tot = score[u];
        v = head[u];
        mn = 9000000000000000LL;
        while ((v >= 0LL)) {
            tot = (tot + dp[v]);
            mn = MIN(mn, dp[v]);
            v = nextEdge[v];
        }
        if ((head[u] >= 0LL)) {
            if ((op[u] == 0LL)) {
                mn = MIN(0LL, mn);
            }
            tot = (tot - mn);
        }
        dp[u] = tot;
        i = (i - 1LL);
    }
    {
        int result = (int)(dp[0LL]);
        free(head);
        free(nextEdge);
        free(order);
        free(dp);
        return result;
    }
}
