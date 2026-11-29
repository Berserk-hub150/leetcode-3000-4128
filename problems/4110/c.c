#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int maximumLength(int* nums, int numsSize, int k) {
    long long n = 0;
    long long i = 0;
    long long zwidth = 0;
    long long ans = 0;
    long long zbase = 0;
    long long zi = 0;
    long long x = 0;
    long long y = 0;
    long long qalo = 0;
    long long qahi = 0;
    long long idx = 0;
    long long qblo = 0;
    long long qbhi = 0;
    long long j = 0;
    long long v = 0;
    long long zmid = 0;
    long long zend = 0;
    long long zj = 0;
    long long zk = 0;
    long long qamid = 0;
    long long qbmid = 0;
    long long* a = NULL;
    long long* scratch = NULL;
    long long* dp = NULL;
    n = numsSize;
    a = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) a[fill] = 0LL;
    i = 0LL;
    while ((i < n)) {
        a[i] = (nums[i] % k);
        i = (i + 1LL);
    }
    scratch = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) scratch[fill] = 0LL;
    zwidth = 1LL;
    while ((zwidth < n)) {
        zbase = 0LL;
        while ((zbase < n)) {
            zmid = MIN(n, (zbase + zwidth));
            zend = MIN(n, (zbase + (2LL * zwidth)));
            zi = zbase;
            zj = zmid;
            zk = zbase;
            while ((zk < zend)) {
                if (((zj >= zend) || ((zi < zmid) && (a[zi] <= a[zj])))) {
                    scratch[zk] = a[zi];
                    zi = (zi + 1LL);
                } else {
                    scratch[zk] = a[zj];
                    zj = (zj + 1LL);
                }
                zk = (zk + 1LL);
            }
            zbase = (zbase + (2LL * zwidth));
        }
        zi = 0LL;
        while ((zi < n)) {
            a[zi] = scratch[zi];
            zi = (zi + 1LL);
        }
        zwidth = (zwidth * 2LL);
    }
    dp = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) dp[fill] = 0LL;
    ans = 1LL;
    i = 0LL;
    while ((i < n)) {
        x = (nums[i] % k);
        y = ((k - x) % k);
        qalo = 0LL;
        qahi = n;
        while ((qalo < qahi)) {
            qamid = ((qalo + qahi) / 2LL);
            if ((a[qamid] < x)) {
                qalo = (qamid + 1LL);
            } else {
                qahi = qamid;
            }
        }
        idx = qalo;
        qblo = 0LL;
        qbhi = n;
        while ((qblo < qbhi)) {
            qbmid = ((qblo + qbhi) / 2LL);
            if ((a[qbmid] < y)) {
                qblo = (qbmid + 1LL);
            } else {
                qbhi = qbmid;
            }
        }
        j = qblo;
        v = 1LL;
        if (((j < n) && (a[j] == y))) {
            v = (dp[j] + 1LL);
        }
        dp[idx] = MAX(dp[idx], v);
        ans = MAX(ans, v);
        i = (i + 1LL);
    }
    {
        int result = (int)(ans);
        free(a);
        free(scratch);
        free(dp);
        return result;
    }
}
