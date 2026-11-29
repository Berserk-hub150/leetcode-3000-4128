#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
long long maxDifference(int* nums, int numsSize) {
    long long n = 0;
    long long next1 = 0;
    long long next2 = 0;
    long long i = 0;
    long long x = 0;
    long long v = 0;
    long long s = 0;
    long long t = 0;
    n = numsSize;
    next1 = 0LL;
    next2 = 0LL;
    i = (n - 1LL);
    while ((i >= 0LL)) {
        x = nums[i];
        v = (x + next1);
        if (((x % 3LL) == 0LL)) {
            v = (x - next1);
        }
        if (((i + 1LL) < n)) {
            s = (x + nums[(i + 1LL)]);
            t = (s + next2);
            if (((s % 3LL) == 0LL)) {
                t = (s - next2);
            }
            v = MAX(v, t);
        }
        next2 = next1;
        next1 = v;
        i = (i - 1LL);
    }
    {
        long long result = (long long)(next1);
        return result;
    }
}
