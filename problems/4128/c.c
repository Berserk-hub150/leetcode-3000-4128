#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
long long* rangeWeightedSum(int* nums, int numsSize, int** queries, int queriesSize, int* queriesColSize, int* returnSize) {
    long long n = 0;
    long long i = 0;
    long long count = 0;
    long long q = 0;
    long long j = 0;
    long long d = 0;
    long long wd = 0;
    long long op = 0;
    long long l = 0;
    long long r = 0;
    long long p = 0;
    long long total = 0;
    long long* a = NULL;
    long long* s = NULL;
    long long* w = NULL;
    long long* out = NULL;
    n = numsSize;
    a = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) a[fill] = 0LL;
    s = (long long*)malloc((size_t)((n + 1LL)) * sizeof(long long));
    for (long long fill = 0; fill < (n + 1LL); ++fill) s[fill] = 0LL;
    w = (long long*)malloc((size_t)((n + 1LL)) * sizeof(long long));
    for (long long fill = 0; fill < (n + 1LL); ++fill) w[fill] = 0LL;
    i = 0LL;
    while ((i < n)) {
        a[i] = nums[i];
        j = (i + 1LL);
        d = a[i];
        wd = (j * d);
        while ((j <= n)) {
            s[j] = (s[j] + d);
            w[j] = (w[j] + wd);
            j = (j + (j & (-j)));
        }
        i = (i + 1LL);
    }
    out = (long long*)malloc((size_t)(queriesSize) * sizeof(long long));
    for (long long fill = 0; fill < queriesSize; ++fill) out[fill] = 0LL;
    count = 0LL;
    q = 0LL;
    while ((q < queriesSize)) {
        op = queries[q][0LL];
        l = queries[q][1LL];
        r = queries[q][2LL];
        if ((op == 1LL)) {
            d = (r - a[l]);
            a[l] = r;
            j = (l + 1LL);
            wd = (j * d);
            while ((j <= n)) {
                s[j] = (s[j] + d);
                w[j] = (w[j] + wd);
                j = (j + (j & (-j)));
            }
        } else {
            p = 0LL;
            total = 0LL;
            j = (r + 1LL);
            while ((j > 0LL)) {
                p = (p + s[j]);
                total = (total + w[j]);
                j = (j - (j & (-j)));
            }
            j = l;
            while ((j > 0LL)) {
                p = (p - s[j]);
                total = (total - w[j]);
                j = (j - (j & (-j)));
            }
            out[count] = (total - (l * p));
            count = (count + 1LL);
        }
        q = (q + 1LL);
    }
    *returnSize = (int)count;
    long long* result = malloc((size_t)count * sizeof(*result));
    for (long long iResult=0; iResult<count; ++iResult) {
        result[iResult] = out[iResult];
    }
    free(a);
    free(s);
    free(w);
    free(out);
    return result;
}
