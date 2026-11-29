#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int* countSuffix(int* nums, int numsSize, int* target, int targetSize, int* returnSize) {
    long long n = 0;
    long long m = 0;
    long long size = 0;
    long long i = 0;
    long long ks = 0;
    long long zwidth = 0;
    long long l = 0;
    long long r = 0;
    long long nonzero = 0;
    long long count = 0;
    long long lo = 0;
    long long zbase = 0;
    long long zi = 0;
    long long x = 0;
    long long qalo = 0;
    long long qahi = 0;
    long long idx = 0;
    long long qblo = 0;
    long long qbhi = 0;
    long long start = 0;
    long long zmid = 0;
    long long zend = 0;
    long long zj = 0;
    long long zk = 0;
    long long qamid = 0;
    long long qbmid = 0;
    long long qclo = 0;
    long long qchi = 0;
    long long qcmid = 0;
    long long* seq = NULL;
    long long* keys = NULL;
    long long* scratch = NULL;
    long long* z = NULL;
    long long* freq = NULL;
    long long* out = NULL;
    n = numsSize;
    m = targetSize;
    size = ((n + m) + 1LL);
    seq = (long long*)malloc((size_t)(size) * sizeof(long long));
    for (long long fill = 0; fill < size; ++fill) seq[fill] = 0LL;
    keys = (long long*)malloc((size_t)((n + m)) * sizeof(long long));
    for (long long fill = 0; fill < (n + m); ++fill) keys[fill] = 0LL;
    i = 0LL;
    while ((i < n)) {
        seq[i] = nums[i];
        keys[i] = nums[i];
        i = (i + 1LL);
    }
    seq[n] = (-9000000000000000LL);
    i = 0LL;
    while ((i < m)) {
        seq[((n + 1LL) + i)] = target[i];
        keys[(n + i)] = target[i];
        i = (i + 1LL);
    }
    ks = (n + m);
    scratch = (long long*)malloc((size_t)(ks) * sizeof(long long));
    for (long long fill = 0; fill < ks; ++fill) scratch[fill] = 0LL;
    zwidth = 1LL;
    while ((zwidth < ks)) {
        zbase = 0LL;
        while ((zbase < ks)) {
            zmid = MIN(ks, (zbase + zwidth));
            zend = MIN(ks, (zbase + (2LL * zwidth)));
            zi = zbase;
            zj = zmid;
            zk = zbase;
            while ((zk < zend)) {
                if (((zj >= zend) || ((zi < zmid) && (keys[zi] <= keys[zj])))) {
                    scratch[zk] = keys[zi];
                    zi = (zi + 1LL);
                } else {
                    scratch[zk] = keys[zj];
                    zj = (zj + 1LL);
                }
                zk = (zk + 1LL);
            }
            zbase = (zbase + (2LL * zwidth));
        }
        zi = 0LL;
        while ((zi < ks)) {
            keys[zi] = scratch[zi];
            zi = (zi + 1LL);
        }
        zwidth = (zwidth * 2LL);
    }
    z = (long long*)malloc((size_t)(size) * sizeof(long long));
    for (long long fill = 0; fill < size; ++fill) z[fill] = 0LL;
    l = 0LL;
    r = 0LL;
    i = 1LL;
    while ((i < size)) {
        if ((i <= r)) {
            z[i] = MIN(((r - i) + 1LL), z[(i - l)]);
        }
        while ((((i + z[i]) < size) && (seq[z[i]] == seq[(i + z[i])]))) {
            z[i] = (z[i] + 1LL);
        }
        if ((((i + z[i]) - 1LL) > r)) {
            l = i;
            r = ((i + z[i]) - 1LL);
        }
        i = (i + 1LL);
    }
    freq = (long long*)malloc((size_t)(ks) * sizeof(long long));
    for (long long fill = 0; fill < ks; ++fill) freq[fill] = 0LL;
    nonzero = 0LL;
    i = 0LL;
    while ((i < n)) {
        x = nums[i];
        qalo = 0LL;
        qahi = ks;
        while ((qalo < qahi)) {
            qamid = ((qalo + qahi) / 2LL);
            if ((keys[qamid] < x)) {
                qalo = (qamid + 1LL);
            } else {
                qahi = qamid;
            }
        }
        idx = qalo;
        if ((freq[idx] == 0LL)) {
            nonzero = (nonzero + 1LL);
        }
        freq[idx] = (freq[idx] + 1LL);
        i = (i + 1LL);
    }
    out = (long long*)malloc((size_t)(MAX(0LL, ((m - n) + 1LL))) * sizeof(long long));
    for (long long fill = 0; fill < MAX(0LL, ((m - n) + 1LL)); ++fill) out[fill] = 0LL;
    count = 0LL;
    lo = 0LL;
    i = 0LL;
    while ((i < m)) {
        x = target[i];
        if (((i > 0LL) && (target[(i - 1LL)] < x))) {
            lo = i;
        }
        qblo = 0LL;
        qbhi = ks;
        while ((qblo < qbhi)) {
            qbmid = ((qblo + qbhi) / 2LL);
            if ((keys[qbmid] < x)) {
                qblo = (qbmid + 1LL);
            } else {
                qbhi = qbmid;
            }
        }
        idx = qblo;
        if ((freq[idx] == 0LL)) {
            nonzero = (nonzero + 1LL);
        }
        freq[idx] = (freq[idx] - 1LL);
        if ((freq[idx] == 0LL)) {
            nonzero = (nonzero - 1LL);
        }
        start = ((i - n) + 1LL);
        if ((start >= 0LL)) {
            if ((nonzero == 0LL)) {
                out[count] = MAX(0LL, ((MIN(z[((n + 1LL) + start)], (n - 1LL)) - MAX((lo - start), 0LL)) + 1LL));
            }
            count = (count + 1LL);
            x = target[start];
            qclo = 0LL;
            qchi = ks;
            while ((qclo < qchi)) {
                qcmid = ((qclo + qchi) / 2LL);
                if ((keys[qcmid] < x)) {
                    qclo = (qcmid + 1LL);
                } else {
                    qchi = qcmid;
                }
            }
            idx = qclo;
            if ((freq[idx] == 0LL)) {
                nonzero = (nonzero + 1LL);
            }
            freq[idx] = (freq[idx] + 1LL);
            if ((freq[idx] == 0LL)) {
                nonzero = (nonzero - 1LL);
            }
        }
        i = (i + 1LL);
    }
    *returnSize = (int)count;
    int* result = malloc((size_t)count * sizeof(*result));
    for (long long iResult=0; iResult<count; ++iResult) {
        result[iResult] = out[iResult];
    }
    free(seq);
    free(keys);
    free(scratch);
    free(z);
    free(freq);
    free(out);
    return result;
}
