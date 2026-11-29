#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
char*** findMismatchedSegments(char* s1, char* s2, int* returnSize, int** returnColumnSizes) {
    long long n = 0;
    long long count = 0;
    long long i = 0;
    long long j = 0;
    long long* out = NULL;
    n = ((long long)strlen(s1));
    out = (long long*)malloc((size_t)((2LL * n)) * sizeof(long long));
    for (long long fill = 0; fill < (2LL * n); ++fill) out[fill] = 0LL;
    count = 0LL;
    i = 0LL;
    while ((i < n)) {
        if ((((unsigned char)s1[i]) == ((unsigned char)s2[i]))) {
            i = (i + 1LL);
        } else {
            j = (i + 1LL);
            while (((j < n) && (((unsigned char)s1[j]) != ((unsigned char)s2[j])))) {
                j = (j + 1LL);
            }
            out[(2LL * count)] = i;
            out[((2LL * count) + 1LL)] = j;
            count = (count + 1LL);
            i = j;
        }
    }
    *returnSize = (int)count;
    char*** result = malloc((size_t)count * sizeof(*result));
    *returnColumnSizes = malloc((size_t)count * sizeof(int));
    for (long long iResult=0; iResult<count; ++iResult) {
        result[iResult] = malloc(2*sizeof(char*));
        long long length=out[2*iResult+1]-out[2*iResult];
        result[iResult][0]=malloc((size_t)length+1); result[iResult][1]=malloc((size_t)length+1);
        memcpy(result[iResult][0],s1+out[2*iResult],length); memcpy(result[iResult][1],s2+out[2*iResult],length);
        result[iResult][0][length]=0; result[iResult][1][length]=0;
        (*returnColumnSizes)[iResult]=2;
    }
    free(out);
    return result;
}
