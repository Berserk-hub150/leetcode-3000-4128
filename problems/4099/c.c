#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int minOperations(int* nums, int numsSize, int* locked, int lockedSize, int k) {
    long long n = 0;
    long long inv = 0;
    long long i = 0;
    long long cnt = 0;
    long long mx = 0;
    long long start = 0;
    long long x = 0;
    long long j = 0;
    long long* bit = NULL;
    n = numsSize;
    bit = (long long*)malloc((size_t)((n + 1LL)) * sizeof(long long));
    for (long long fill = 0; fill < (n + 1LL); ++fill) bit[fill] = 0LL;
    inv = 0LL;
    i = (n - 1LL);
    while ((i >= 0LL)) {
        x = (nums[i] - 1LL);
        while ((x > 0LL)) {
            inv = (inv + bit[x]);
            x = (x - (x & (-x)));
        }
        x = nums[i];
        while ((x <= n)) {
            bit[x] = (bit[x] + 1LL);
            x = (x + (x & (-x)));
        }
        i = (i - 1LL);
    }
    cnt = 0LL;
    mx = 0LL;
    start = 0LL;
    i = 0LL;
    while ((i < n)) {
        mx = MAX(mx, nums[i]);
        if ((mx == (i + 1LL))) {
            if ((i > start)) {
                j = start;
                while ((j <= i)) {
                    cnt = (cnt + locked[j]);
                    j = (j + 1LL);
                }
            }
            start = (i + 1LL);
        }
        i = (i + 1LL);
    }
    if ((cnt > k)) {
        {
            int result = (int)((-1LL));
            free(bit);
            return result;
        }
    }
    {
        int result = (int)((cnt + inv));
        free(bit);
        return result;
    }
}
