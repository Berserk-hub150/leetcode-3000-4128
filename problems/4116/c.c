#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
char** assignUmbrella(int* rain, int rainSize, int* returnSize) {
    long long n = 0;
    long long a = 0;
    long long b = 0;
    long long i = 0;
    long long* out = NULL;
    n = rainSize;
    out = (long long*)malloc((size_t)(n) * sizeof(long long));
    for (long long fill = 0; fill < n; ++fill) out[fill] = 0LL;
    a = 0LL;
    b = 0LL;
    i = 0LL;
    while ((i < n)) {
        if ((rain[i] == 0LL)) {
            out[i] = 0LL;
        } else {
            if (((a <= b) && ((i + 1LL) < n) && (rain[(i + 1LL)] == 1LL))) {
                out[i] = 1LL;
                a = (a + 1LL);
            } else {
                out[i] = 2LL;
                b = (b + 1LL);
            }
        }
        i = (i + 1LL);
    }
    *returnSize = (int)n;
    char** result = malloc((size_t)n * sizeof(*result));
    for (long long iResult=0; iResult<n; ++iResult) {
        const char* label = out[iResult]==0 ? "None" : (out[iResult]==1 ? "Alice" : "Bob");
        result[iResult]=malloc(strlen(label)+1); strcpy(result[iResult],label);
    }
    free(out);
    return result;
}
