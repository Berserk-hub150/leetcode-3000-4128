#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int countSuffix(int* nums, int numsSize, int* target, int targetSize) {
    long long n = 0;
    long long i = 0;
    long long zawidth = 0;
    long long zbwidth = 0;
    long long hi = 0;
    long long lo = 0;
    long long zabase = 0;
    long long zai = 0;
    long long zbbase = 0;
    long long zbi = 0;
    long long zamid = 0;
    long long zaend = 0;
    long long zaj = 0;
    long long zak = 0;
    long long zbmid = 0;
    long long zbend = 0;
    long long zbj = 0;
    long long zbk = 0;
    long long* a = NULL;
    long long* b = NULL;
    long long* scratchA = NULL;
    long long* scratchB = NULL;
    n = numsSize;
    a = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) a[fill] = 0LL;
    b = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) b[fill] = 0LL;
    i = 0LL;
    while ((i < n)) {
        a[i] = nums[i];
        b[i] = target[i];
        i = (i + 1LL);
    }
    scratchA = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) scratchA[fill] = 0LL;
    zawidth = 1LL;
    while ((zawidth < n)) {
        zabase = 0LL;
        while ((zabase < n)) {
            zamid = MIN(n, (zabase + zawidth));
            zaend = MIN(n, (zabase + (2LL * zawidth)));
            zai = zabase;
            zaj = zamid;
            zak = zabase;
            while ((zak < zaend)) {
                if (((zaj >= zaend) || ((zai < zamid) && (a[zai] <= a[zaj])))) {
                    scratchA[zak] = a[zai];
                    zai = (zai + 1LL);
                } else {
                    scratchA[zak] = a[zaj];
                    zaj = (zaj + 1LL);
                }
                zak = (zak + 1LL);
            }
            zabase = (zabase + (2LL * zawidth));
        }
        zai = 0LL;
        while ((zai < n)) {
            a[zai] = scratchA[zai];
            zai = (zai + 1LL);
        }
        zawidth = (zawidth * 2LL);
    }
    scratchB = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) scratchB[fill] = 0LL;
    zbwidth = 1LL;
    while ((zbwidth < n)) {
        zbbase = 0LL;
        while ((zbbase < n)) {
            zbmid = MIN(n, (zbbase + zbwidth));
            zbend = MIN(n, (zbbase + (2LL * zbwidth)));
            zbi = zbbase;
            zbj = zbmid;
            zbk = zbbase;
            while ((zbk < zbend)) {
                if (((zbj >= zbend) || ((zbi < zbmid) && (b[zbi] <= b[zbj])))) {
                    scratchB[zbk] = b[zbi];
                    zbi = (zbi + 1LL);
                } else {
                    scratchB[zbk] = b[zbj];
                    zbj = (zbj + 1LL);
                }
                zbk = (zbk + 1LL);
            }
            zbbase = (zbbase + (2LL * zbwidth));
        }
        zbi = 0LL;
        while ((zbi < n)) {
            b[zbi] = scratchB[zbi];
            zbi = (zbi + 1LL);
        }
        zbwidth = (zbwidth * 2LL);
    }
    i = 0LL;
    while ((i < n)) {
        if ((a[i] != b[i])) {
            {
                int result = (int)(0LL);
                free(a);
                free(b);
                free(scratchA);
                free(scratchB);
                return result;
            }
        }
        i = (i + 1LL);
    }
    hi = (n - 1LL);
    i = 0LL;
    while ((i < n)) {
        if ((nums[i] != target[i])) {
            hi = i;
            break;
        }
        i = (i + 1LL);
    }
    lo = 0LL;
    i = (n - 1LL);
    while ((i > 0LL)) {
        if ((target[(i - 1LL)] < target[i])) {
            lo = i;
            break;
        }
        i = (i - 1LL);
    }
    {
        int result = (int)(MAX(0LL, ((hi - lo) + 1LL)));
        free(a);
        free(b);
        free(scratchA);
        free(scratchB);
        return result;
    }
}
