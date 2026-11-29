#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
bool repeatedStringMatch(char* a, char* b, int x, int y) {
    long long n = 0;
    long long m = 0;
    long long u = 0;
    long long v = 0;
    long long length = 0;
    long long count = 0;
    long long i = 0;
    long long j = 0;
    long long t = 0;
    long long* f = NULL;
    n = ((long long)strlen(a));
    m = ((long long)strlen(b));
    u = n;
    v = m;
    while ((v > 0LL)) {
        t = (u % v);
        u = v;
        v = t;
    }
    length = MIN((m * y), ((n + m) - u));
    count = n;
    if ((length == ((n + m) - u))) {
        count = u;
    }
    count = MIN(count, (((n * x) - (m * y)) + 1LL));
    if ((count <= 0LL)) {
        {
            bool result = (bool)(false);
            free(f);
            return result;
        }
    }
    if ((length == 0LL)) {
        {
            bool result = (bool)(true);
            free(f);
            return result;
        }
    }
    f = (long long*)malloc((size_t)(length) * sizeof(long long));
    for (long long fill = 0; fill < length; ++fill) f[fill] = 0LL;
    i = 1LL;
    j = 0LL;
    while ((i < length)) {
        while (((j > 0LL) && (((unsigned char)b[(i % m)]) != ((unsigned char)b[(j % m)])))) {
            j = f[(j - 1LL)];
        }
        if ((((unsigned char)b[(i % m)]) == ((unsigned char)b[(j % m)]))) {
            j = (j + 1LL);
        }
        f[i] = j;
        i = (i + 1LL);
    }
    j = 0LL;
    i = 0LL;
    while ((i < ((length + count) - 1LL))) {
        while (((j > 0LL) && (((unsigned char)a[(i % n)]) != ((unsigned char)b[(j % m)])))) {
            j = f[(j - 1LL)];
        }
        if ((((unsigned char)a[(i % n)]) == ((unsigned char)b[(j % m)]))) {
            j = (j + 1LL);
        }
        if ((j == length)) {
            {
                bool result = (bool)(true);
                free(f);
                return result;
            }
        }
        i = (i + 1LL);
    }
    {
        bool result = (bool)(false);
        free(f);
        return result;
    }
}
