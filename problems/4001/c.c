#include <stdlib.h>

int** aggregateTimeSeries(int** series1, int series1Size, int* series1ColSize,
                          int** series2, int series2Size, int* series2ColSize,
                          int* returnSize, int** returnColumnSizes) {
    (void)series1ColSize;
    (void)series2ColSize;
    int cap = series1Size + series2Size;
    int** result = malloc((size_t)cap * sizeof(*result));
    *returnColumnSizes = malloc((size_t)cap * sizeof(**returnColumnSizes));
    int i = 0, j = 0, k = 0;
    while (i < series1Size || j < series2Size) {
        int t, value;
        if (i == series1Size) {
            t = series2[j][0]; value = series2[j++][1];
        } else if (j == series2Size) {
            t = series1[i][0]; value = series1[i++][1];
        } else {
            int a = series1[i][0], b = series2[j][0];
            t = a < b ? a : b;
            value = series1[i][1] + series2[j][1];
            if (a <= b) ++i;
            if (b <= a) ++j;
        }
        result[k] = malloc(2 * sizeof(int));
        result[k][0] = t;
        result[k][1] = value;
        (*returnColumnSizes)[k++] = 2;
    }
    *returnSize = k;
    return result;
}
