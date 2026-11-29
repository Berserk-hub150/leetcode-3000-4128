#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
long long countValidSubstrings(char* s) {
    long long a = 0;
    long long b = 0;
    long long c = 0;
    long long ans = 0;
    long long i = 0;
    long long x = 0;
    a = (-1LL);
    b = (-1LL);
    c = (-1LL);
    ans = 0LL;
    i = 0LL;
    while ((i < ((long long)strlen(s)))) {
        x = ((unsigned char)s[i]);
        if ((x == 97LL)) {
            a = i;
        } else {
            if ((x == 98LL)) {
                b = a;
            } else {
                if ((x == 99LL)) {
                    c = b;
                }
            }
        }
        ans = ((ans + i) - c);
        i = (i + 1LL);
    }
    {
        long long result = (long long)(ans);
        return result;
    }
}
