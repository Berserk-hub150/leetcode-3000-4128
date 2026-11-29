#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
long long maxRevenue(int* positions, int positionsSize, int* revenue, int revenueSize, int gap, long long boost) {
    long long n = 0;
    long long i = 0;
    long long width = 0;
    long long ans = 0;
    long long base = 0;
    long long lo = 0;
    long long hi = 0;
    long long left = 0;
    long long mid = 0;
    long long endIndex = 0;
    long long j = 0;
    long long k = 0;
    long long* x = NULL;
    long long* a = NULL;
    long long* sx = NULL;
    long long* sa = NULL;
    long long* pre = NULL;
    long long* suf = NULL;
    n = positionsSize;
    x = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) x[fill] = 0LL;
    a = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) a[fill] = 0LL;
    i = 0LL;
    while ((i < n)) {
        x[i] = positions[i];
        a[i] = revenue[i];
        i = (i + 1LL);
    }
    sx = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) sx[fill] = 0LL;
    sa = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) sa[fill] = 0LL;
    width = 1LL;
    while ((width < n)) {
        base = 0LL;
        while ((base < n)) {
            mid = MIN(n, (base + width));
            endIndex = MIN(n, (base + (2LL * width)));
            i = base;
            j = mid;
            k = base;
            while ((k < endIndex)) {
                if (((j >= endIndex) || ((i < mid) && (x[i] <= x[j])))) {
                    sx[k] = x[i];
                    sa[k] = a[i];
                    i = (i + 1LL);
                } else {
                    sx[k] = x[j];
                    sa[k] = a[j];
                    j = (j + 1LL);
                }
                k = (k + 1LL);
            }
            base = (base + (2LL * width));
        }
        i = 0LL;
        while ((i < n)) {
            x[i] = sx[i];
            a[i] = sa[i];
            i = (i + 1LL);
        }
        width = (width * 2LL);
    }
    pre = (long long*)malloc((size_t)((n + 1LL)) * sizeof(long long));
    for (long long fill = 0; fill < (n + 1LL); ++fill) pre[fill] = 0LL;
    suf = (long long*)malloc((size_t)((n + 1LL)) * sizeof(long long));
    for (long long fill = 0; fill < (n + 1LL); ++fill) suf[fill] = 0LL;
    i = 0LL;
    while ((i < n)) {
        lo = 0LL;
        hi = i;
        while ((lo < hi)) {
            mid = ((lo + hi) / 2LL);
            if ((x[mid] <= (x[i] - gap))) {
                lo = (mid + 1LL);
            } else {
                hi = mid;
            }
        }
        pre[(i + 1LL)] = MAX(pre[i], (a[i] + pre[lo]));
        i = (i + 1LL);
    }
    i = (n - 1LL);
    while ((i >= 0LL)) {
        lo = (i + 1LL);
        hi = n;
        while ((lo < hi)) {
            mid = ((lo + hi) / 2LL);
            if ((x[mid] < (x[i] + gap))) {
                lo = (mid + 1LL);
            } else {
                hi = mid;
            }
        }
        suf[i] = MAX(suf[(i + 1LL)], (a[i] + suf[lo]));
        i = (i - 1LL);
    }
    ans = pre[n];
    i = 0LL;
    while ((i < n)) {
        lo = 0LL;
        hi = i;
        while ((lo < hi)) {
            mid = ((lo + hi) / 2LL);
            if ((x[mid] <= (x[i] - (2LL * gap)))) {
                lo = (mid + 1LL);
            } else {
                hi = mid;
            }
        }
        left = lo;
        lo = (i + 1LL);
        hi = n;
        while ((lo < hi)) {
            mid = ((lo + hi) / 2LL);
            if ((x[mid] < (x[i] + (2LL * gap)))) {
                lo = (mid + 1LL);
            } else {
                hi = mid;
            }
        }
        ans = MAX(ans, ((pre[left] + (a[i] * boost)) + suf[lo]));
        i = (i + 1LL);
    }
    {
        long long result = (long long)(ans);
        free(x);
        free(a);
        free(sx);
        free(sa);
        free(pre);
        free(suf);
        return result;
    }
}
