#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
long long minCost(int* nums, int numsSize) {
    long long n = 0;
    long long even = 0;
    long long odd = 0;
    long long i = 0;
    long long x = 0;
    long long newEven = 0;
    n = numsSize;
    even = 0LL;
    odd = 9000000000000000LL;
    i = 1LL;
    while (((i + 1LL) < n)) {
        x = nums[i];
        newEven = MIN(even, (odd + x));
        odd = MIN(odd, (even + x));
        even = newEven;
        i = (i + 1LL);
    }
    {
        long long result = (long long)(((nums[0LL] + nums[(n - 1LL)]) + even));
        return result;
    }
}
