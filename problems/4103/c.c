#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
bool canRemoveAll(int* types, int typesSize, int* colors, int colorsSize, int* groupSize, int groupSizeSize) {
    long long n = 0;
    long long top = 0;
    long long i = 0;
    long long t = 0;
    long long c = 0;
    long long* st = NULL;
    long long* sc = NULL;
    long long* counts = NULL;
    n = typesSize;
    st = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) st[fill] = 0LL;
    sc = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) sc[fill] = 0LL;
    counts = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) counts[fill] = 0LL;
    top = 0LL;
    i = 0LL;
    while ((i < n)) {
        t = types[i];
        c = colors[i];
        if (((top == 0LL) || (st[(top - 1LL)] != t) || (sc[(top - 1LL)] != c))) {
            st[top] = t;
            sc[top] = c;
            counts[top] = 0LL;
            top = (top + 1LL);
        }
        counts[(top - 1LL)] = (counts[(top - 1LL)] + 1LL);
        if ((counts[(top - 1LL)] == groupSize[t])) {
            top = (top - 1LL);
        }
        i = (i + 1LL);
    }
    {
        bool result = (bool)((top == 0LL));
        free(st);
        free(sc);
        free(counts);
        return result;
    }
}
