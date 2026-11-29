#include <stdbool.h>
#include <stdlib.h>
#include <string.h>
#define MIN(a,b) ((a)<(b)?(a):(b))
#define MAX(a,b) ((a)>(b)?(a):(b))
int sumOfGoodIntegers(long long n, long long k) {
    long long modulus = 0;
    long long hi = 0;
    long long lo = 0;
    long long weight = 0;
    long long ans = 0;
    long long side = 0;
    long long bound = 0;
    long long ct0 = 0;
    long long ct1 = 0;
    long long sum0 = 0;
    long long sum1 = 0;
    long long w = 0;
    long long total = 0;
    long long bn = 0;
    long long bv = 0;
    long long nct0 = 0;
    long long nct1 = 0;
    long long nsum0 = 0;
    long long nsum1 = 0;
    long long tight = 0;
    long long cnt = 0;
    long long up = 0;
    long long cur = 0;
    long long val = 0;
    modulus = 1000000007LL;
    hi = (n + k);
    lo = (MAX(1LL, (n - k)) - 1LL);
    weight = 1LL;
    while (((weight * 2LL) <= hi)) {
        weight = (weight * 2LL);
    }
    ans = 0LL;
    side = 0LL;
    while ((side < 2LL)) {
        bound = hi;
        if ((side == 1LL)) {
            bound = lo;
        }
        ct0 = 0LL;
        ct1 = 1LL;
        sum0 = 0LL;
        sum1 = 0LL;
        w = weight;
        while ((w > 0LL)) {
            bn = ((n / w) % 2LL);
            bv = ((bound / w) % 2LL);
            nct0 = 0LL;
            nct1 = 0LL;
            nsum0 = 0LL;
            nsum1 = 0LL;
            tight = 0LL;
            while ((tight < 2LL)) {
                cnt = ct0;
                total = sum0;
                up = 1LL;
                if ((tight == 1LL)) {
                    cnt = ct1;
                    total = sum1;
                    up = bv;
                }
                cur = 0LL;
                while ((cur <= up)) {
                    if (((cur == 0LL) || (bn == 0LL))) {
                        val = ((total + ((cnt * ((cur * w) % modulus)) % modulus)) % modulus);
                        if (((tight == 1LL) && (cur == up))) {
                            nct1 = ((nct1 + cnt) % modulus);
                            nsum1 = ((nsum1 + val) % modulus);
                        } else {
                            nct0 = ((nct0 + cnt) % modulus);
                            nsum0 = ((nsum0 + val) % modulus);
                        }
                    }
                    cur = (cur + 1LL);
                }
                tight = (tight + 1LL);
            }
            ct0 = nct0;
            ct1 = nct1;
            sum0 = nsum0;
            sum1 = nsum1;
            w = (w / 2LL);
        }
        total = ((sum0 + sum1) % modulus);
        if ((side == 0LL)) {
            ans = total;
        } else {
            ans = (((ans - total) + modulus) % modulus);
        }
        side = (side + 1LL);
    }
    {
        int result = (int)(ans);
        return result;
    }
}
