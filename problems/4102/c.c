#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
long long countValidSubstrings(char* s) {
    long long ans = 0;
    long long last = 0;
    long long i = 0;
    ans = 0LL;
    last = (-1LL);
    i = 0LL;
    while ((i < ((long long)strlen(s)))) {
        if (((i >= 2LL) && (((unsigned char)s[(i - 2LL)]) == 97LL) && (((unsigned char)s[(i - 1LL)]) == 98LL) && (((unsigned char)s[i]) == 99LL))) {
            last = (i - 2LL);
        }
        ans = ((ans + i) - last);
        i = (i + 1LL);
    }
    {
        long long result = (long long)(ans);
        return result;
    }
}
