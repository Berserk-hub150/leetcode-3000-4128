#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
long long minOperations(int* nums, int numsSize) {
    long long n = 0;
    long long side = 0;
    long long ans = 0;
    long long i = 0;
    long long top = 0;
    long long cost = 0;
    long long j = 0;
    long long v = 0;
    long long x = 0;
    long long t = 0;
    long long last = 0;
    long long pos = 0;
    long long child = 0;
    long long par = 0;
    long long* lc = NULL;
    long long* lh = NULL;
    long long* rc = NULL;
    long long* rh = NULL;
    long long* heap = NULL;
    n = numsSize;
    if ((n < 3LL)) {
        {
            long long result = ((-1LL));
            free(lc);
            free(lh);
            free(rc);
            free(rh);
            free(heap);
            return result;
        }
    }
    lc = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) lc[fill] = 0LL;
    lh = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) lh[fill] = 0LL;
    rc = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) rc[fill] = 0LL;
    rh = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) rh[fill] = 0LL;
    heap = (long long*)malloc((size_t)(((2LL * n) + 2LL)) * sizeof(long long));
    for (long long fill = 0; fill < ((2LL * n) + 2LL); ++fill) heap[fill] = 0LL;
    side = 0LL;
    while ((side < 2LL)) {
        top = 0LL;
        cost = 0LL;
        i = 0LL;
        while ((i < n)) {
            j = i;
            if ((side == 1LL)) {
                j = ((n - 1LL) - i);
            }
            v = (nums[j] - i);
            x = MAX(1LL, v);
            cost = ((cost + x) - v);
            t = 0LL;
            while ((t < 2LL)) {
                pos = top;
                top = (top + 1LL);
                while ((pos > 0LL)) {
                    par = ((pos - 1LL) / 2LL);
                    if ((heap[par] >= x)) {
                        break;
                    }
                    heap[pos] = heap[par];
                    pos = par;
                }
                heap[pos] = x;
                t = (t + 1LL);
            }
            cost = ((cost + heap[0LL]) - x);
            top = (top - 1LL);
            last = heap[top];
            pos = 0LL;
            while ((((2LL * pos) + 1LL) < top)) {
                child = ((2LL * pos) + 1LL);
                if ((((child + 1LL) < top) && (heap[(child + 1LL)] > heap[child]))) {
                    child = (child + 1LL);
                }
                if ((heap[child] <= last)) {
                    break;
                }
                heap[pos] = heap[child];
                pos = child;
            }
            heap[pos] = last;
            if ((side == 0LL)) {
                lc[j] = cost;
                lh[j] = (heap[0LL] + i);
            } else {
                rc[j] = cost;
                rh[j] = (heap[0LL] + i);
            }
            i = (i + 1LL);
        }
        side = (side + 1LL);
    }
    ans = 9223372036854775807LL;
    i = 1LL;
    while (((i + 1LL) < n)) {
        ans = MIN(ans, ((lc[(i - 1LL)] + rc[(i + 1LL)]) + MAX(0LL, ((MAX(lh[(i - 1LL)], rh[(i + 1LL)]) + 1LL) - nums[i]))));
        i = (i + 1LL);
    }
    {
        long long result = (ans);
        free(lc);
        free(lh);
        free(rc);
        free(rh);
        free(heap);
        return result;
    }
}
