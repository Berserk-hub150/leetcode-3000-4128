#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
long long countConsistent(int* nums, int numsSize) {
    long long n = 0;
    long long top = 0;
    long long i = 0;
    long long ans = 0;
    long long x = 0;
    long long right = 0;
    long long* left = NULL;
    long long* st = NULL;
    n = numsSize;
    left = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) left[fill] = (-1LL);
    st = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) st[fill] = 0LL;
    top = 0LL;
    i = 0LL;
    while ((i < n)) {
        x = nums[i];
        while (((top > 0LL) && ((nums[st[(top - 1LL)]] & x) == x))) {
            top = (top - 1LL);
        }
        if ((top > 0LL)) {
            left[i] = st[(top - 1LL)];
        }
        st[top] = i;
        top = (top + 1LL);
        i = (i + 1LL);
    }
    top = 0LL;
    ans = 0LL;
    i = (n - 1LL);
    while ((i >= 0LL)) {
        x = nums[i];
        while (((top > 0LL) && (nums[st[(top - 1LL)]] != x) && ((nums[st[(top - 1LL)]] & x) == x))) {
            top = (top - 1LL);
        }
        right = n;
        if ((top > 0LL)) {
            right = st[(top - 1LL)];
        }
        ans = (ans + ((i - left[i]) * (right - i)));
        st[top] = i;
        top = (top + 1LL);
        i = (i - 1LL);
    }
    {
        long long result = (long long)(ans);
        free(left);
        free(st);
        return result;
    }
}
