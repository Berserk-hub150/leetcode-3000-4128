#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int** findDisappearedNumbers(int* nums, int numsSize, int lower, int upper, int* returnSize, int** returnColumnSizes) {
    long long n = 0;
    long long i = 0;
    long long zwidth = 0;
    long long count = 0;
    long long pre = 0;
    long long zbase = 0;
    long long zi = 0;
    long long x = 0;
    long long zmid = 0;
    long long zend = 0;
    long long zj = 0;
    long long zk = 0;
    long long* a = NULL;
    long long* scratch = NULL;
    long long* out = NULL;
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
    out = (long long*)malloc((size_t)((2LL * (n + 1LL))) * sizeof(long long));
    for (long long fill = 0; fill < (2LL * (n + 1LL)); ++fill) out[fill] = 0LL;
    count = 0LL;
    pre = lower;
    i = 0LL;
    while ((i < n)) {
        x = a[i];
        if (((x >= lower) && (x <= upper))) {
            if ((x > pre)) {
                out[(2LL * count)] = pre;
                out[((2LL * count) + 1LL)] = (x - 1LL);
                count = (count + 1LL);
            }
            pre = MAX(pre, (x + 1LL));
        }
        i = (i + 1LL);
    }
    if ((pre <= upper)) {
        out[(2LL * count)] = pre;
        out[((2LL * count) + 1LL)] = upper;
        count = (count + 1LL);
    }
    *returnSize = (int)count;
    int** result = malloc((size_t)count * sizeof(*result));
    *returnColumnSizes = malloc((size_t)count * sizeof(int));
    for (long long iResult=0; iResult<count; ++iResult) {
        result[iResult] = malloc(2*sizeof(int));
        result[iResult][0]=(int)out[2*iResult]; result[iResult][1]=(int)out[2*iResult+1];
        (*returnColumnSizes)[iResult]=2;
    }
    free(a);
    free(scratch);
    free(out);
    return result;
}
