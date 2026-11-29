#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int findMirrorException(int* nums, int numsSize) {
    long long n = 0;
    long long i = 0;
    long long zwidth = 0;
    long long zbase = 0;
    long long zi = 0;
    long long x = 0;
    long long rev = 0;
    long long qlo = 0;
    long long qhi = 0;
    long long idx = 0;
    long long zmid = 0;
    long long zend = 0;
    long long zj = 0;
    long long zk = 0;
    long long qmid = 0;
    long long* a = NULL;
    long long* scratch = NULL;
    n = numsSize;
    a = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) a[fill] = 0LL;
    i = 0LL;
    while ((i < n)) {
        a[i] = nums[i];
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
    i = 0LL;
    while ((i < n)) {
        x = nums[i];
        rev = 0LL;
        while ((x > 0LL)) {
            rev = ((rev * 10LL) + (x % 10LL));
            x = (x / 10LL);
        }
        qlo = 0LL;
        qhi = n;
        while ((qlo < qhi)) {
            qmid = ((qlo + qhi) / 2LL);
            if ((a[qmid] < rev)) {
                qlo = (qmid + 1LL);
            } else {
                qhi = qmid;
            }
        }
        idx = qlo;
        if (((idx == n) || (a[idx] != rev))) {
            {
                int result = (int)(nums[i]);
                free(a);
                free(scratch);
                return result;
            }
        }
        i = (i + 1LL);
    }
    {
        int result = (int)((-1LL));
        free(a);
        free(scratch);
        return result;
    }
}
