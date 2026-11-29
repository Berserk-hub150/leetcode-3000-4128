#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int minRange(int a, int b, int c) {
    long long lo = 0;
    long long hi = 0;
    long long mid = 0;
    lo = MIN(a, MIN(b, c));
    hi = MAX(a, MAX(b, c));
    mid = ((((a + b) + c) - lo) - hi);
    {
        int result = (int)(MIN((hi - lo), mid));
        return result;
    }
}
