#include <stdlib.h>
int minBishopMoves(int* source, int sourceSize, int* target, int targetSize) {
    int dr = source[0] - target[0], dc = source[1] - target[1];
    if ((dr + dc) % 2 != 0) return -1;
        if (abs(dr) == abs(dc)) return 1;
    return 2;
}
