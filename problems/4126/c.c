#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int countValidStrings(int n, int k) {
    long long modulus = 0;
    long long first = 0;
    long long ans = 0;
    long long side = 0;
    long long a = 0;
    long long exp = 0;
    modulus = 1000000007LL;
    first = MIN(n, k);
    ans = 1LL;
    side = 0LL;
    while ((side < 2LL)) {
        a = 26LL;
        exp = first;
        if ((side == 1LL)) {
            a = 25LL;
            exp = (n - first);
        }
        while ((exp > 0LL)) {
            if (((exp % 2LL) == 1LL)) {
                ans = ((ans * a) % modulus);
            }
            a = ((a * a) % modulus);
            exp = (exp / 2LL);
        }
        side = (side + 1LL);
    }
    {
        int result = (int)(ans);
        return result;
    }
}
