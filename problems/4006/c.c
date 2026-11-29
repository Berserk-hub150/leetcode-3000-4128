#include <stdlib.h>
int countValidPrefixes(char* s) {
    int b = 0, ans = 0;
    for (; *s; ++s) {
        b += *s == '1' ? 1 : -1;
        ans += abs(b) <= 1;
    }
    return ans;
}
