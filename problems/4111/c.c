#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int countConsistent(int* nums, int numsSize) {
    long long n = 0;
    long long ans = 0;
    long long i = 0;
    long long a = 0;
    long long b = 0;
    long long j = 0;
    n = numsSize;
    ans = 0LL;
    i = 0LL;
    while ((i < n)) {
        a = nums[i];
        b = a;
        j = i;
        while ((j < n)) {
            a = (a & nums[j]);
            b = MIN(b, nums[j]);
            if ((a == b)) {
                ans = (ans + 1LL);
            }
            j = (j + 1LL);
        }
        i = (i + 1LL);
    }
    {
        int result = (int)(ans);
        return result;
    }
}
