#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int minActivationCost(int** edges, int edgesSize, int* edgesColSize, int* values, int valuesSize) {
    long long n = 0;
    long long i = 0;
    long long ans = 0;
    long long x = 0;
    long long b = 0;
    long long u = 0;
    long long v = 0;
    long long w = 0;
    long long* p = NULL;
    long long* best = NULL;
    n = valuesSize;
    p = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) p[fill] = 0LL;
    best = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) best[fill] = 9000000000000000LL;
    i = 0LL;
    while ((i < n)) {
        x = values[i];
        b = 0LL;
        while ((x > 0LL)) {
            x = (x & (x - 1LL));
            b = (1LL - b);
        }
        p[i] = b;
        i = (i + 1LL);
    }
    ans = 9000000000000000LL;
    i = 0LL;
    while ((i < edgesSize)) {
        u = edges[i][0LL];
        v = edges[i][1LL];
        w = edges[i][2LL];
        if ((p[u] == p[v])) {
            ans = MIN(ans, w);
        } else {
            if ((p[u] > p[v])) {
                u = v;
            }
            ans = MIN(ans, (best[u] + w));
            best[u] = MIN(best[u], w);
        }
        i = (i + 1LL);
    }
    if ((ans == 9000000000000000LL)) {
        {
            int result = (int)((-1LL));
            free(p);
            free(best);
            return result;
        }
    }
    {
        int result = (int)(ans);
        free(p);
        free(best);
        return result;
    }
}
