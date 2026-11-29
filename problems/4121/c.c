#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
long long minCost(int* nums, int numsSize) {
    long long n = 0;
    long long ans = 0;
    long long l = 0;
    long long r = 0;
    long long x = 0;
    n = numsSize;
    ans = 9000000000000000LL;
    l = 0LL;
    r = 0LL;
    while ((r < n)) {
        x = nums[r];
        if (((r == (n - 1LL)) || (x != nums[(r + 1LL)]))) {
            if (((r > 0LL) && (l < (n - 1LL)))) {
                ans = MIN(ans, ((((l + n) - r) - 1LL) * x));
            }
            l = (r + 1LL);
        }
        r = (r + 1LL);
    }
    {
        long long result = (long long)(ans);
        return result;
    }
}
