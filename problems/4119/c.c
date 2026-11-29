#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int minSetBits(int* nums, int numsSize, int k) {
    long long bits = 0;
    long long mx = 0;
    long long i = 0;
    long long size = 0;
    long long b = 0;
    long long ans = 0;
    long long y = 0;
    long long x = 0;
    long long mask = 0;
    long long step = 0;
    long long base = 0;
    long long c = 0;
    long long* counts = NULL;
    long long* bad = NULL;
    bits = 1LL;
    mx = 0LL;
    i = 0LL;
    while ((i < numsSize)) {
        mx = MAX(mx, nums[i]);
        i = (i + 1LL);
    }
    while (((1LL << bits) <= mx)) {
        bits = (bits + 1LL);
    }
    size = (1LL << bits);
    counts = (long long*)malloc((size_t)(bits) * sizeof(long long));
    for (long long fill = 0; fill < bits; ++fill) counts[fill] = 0LL;
    bad = (long long*)malloc((size_t)(size) * sizeof(long long));
    for (long long fill = 0; fill < size; ++fill) bad[fill] = 0LL;
    i = 0LL;
    while ((i < numsSize)) {
        x = nums[i];
        b = 0LL;
        mask = 0LL;
        while ((b < bits)) {
            counts[b] = (counts[b] + ((x >> b) & 1LL));
            if ((i >= k)) {
                counts[b] = (counts[b] - ((nums[(i - k)] >> b) & 1LL));
            }
            if ((counts[b] == k)) {
                mask = (mask | (1LL << b));
            }
            b = (b + 1LL);
        }
        if ((i >= (k - 1LL))) {
            if ((mask == 0LL)) {
                {
                    int result = (int)((-1LL));
                    free(counts);
                    free(bad);
                    return result;
                }
            }
            bad[mask] = 1LL;
        }
        i = (i + 1LL);
    }
    b = 0LL;
    while ((b < bits)) {
        step = (1LL << b);
        base = 0LL;
        while ((base < size)) {
            i = base;
            while ((i < (base + step))) {
                bad[(i + step)] = (bad[(i + step)] | bad[i]);
                i = (i + 1LL);
            }
            base = (base + (2LL * step));
        }
        b = (b + 1LL);
    }
    ans = bits;
    y = 1LL;
    while ((y < size)) {
        if ((bad[((size - 1LL) ^ y)] == 0LL)) {
            c = 0LL;
            x = y;
            while ((x > 0LL)) {
                x = (x & (x - 1LL));
                c = (c + 1LL);
            }
            ans = MIN(ans, c);
        }
        y = (y + 1LL);
    }
    {
        int result = (int)(ans);
        free(counts);
        free(bad);
        return result;
    }
}
