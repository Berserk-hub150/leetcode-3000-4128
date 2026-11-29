#include <stdbool.h>
#include <string.h>
bool isPalindromic(char* s) {
    size_t n = strlen(s);
    for (size_t i=0; i<n; ++i) {
        unsigned int a = (unsigned char)s[i], b = (unsigned char)s[n-1-i];
        for (int bit=0; bit<8; ++bit)
            if (((a >> bit)&1) != ((b >> (7-bit))&1)) return false;
    }
    return true;
}
