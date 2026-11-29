import "dart:math";
class Solution {
    int sumOfGoodIntegers(int n, int k) {
        int modulus = 0;
        int hi = 0;
        int lo = 0;
        int weight = 0;
        int ans = 0;
        int side = 0;
        int bound = 0;
        int ct0 = 0;
        int ct1 = 0;
        int sum0 = 0;
        int sum1 = 0;
        int w = 0;
        int total = 0;
        int bn = 0;
        int bv = 0;
        int nct0 = 0;
        int nct1 = 0;
        int nsum0 = 0;
        int nsum1 = 0;
        int tight = 0;
        int cnt = 0;
        int up = 0;
        int cur = 0;
        int val = 0;
        modulus = 1000000007;
        hi = (n + k);
        lo = (max(1, (n - k)) - 1);
        weight = 1;
        while (((weight * 2) <= hi)) {
            weight = (weight * 2);
        }
        ans = 0;
        side = 0;
        while ((side < 2)) {
            bound = hi;
            if ((side == 1)) {
                bound = lo;
            }
            ct0 = 0;
            ct1 = 1;
            sum0 = 0;
            sum1 = 0;
            w = weight;
            while ((w > 0)) {
                bn = ((n ~/ w) % 2);
                bv = ((bound ~/ w) % 2);
                nct0 = 0;
                nct1 = 0;
                nsum0 = 0;
                nsum1 = 0;
                tight = 0;
                while ((tight < 2)) {
                    cnt = ct0;
                    total = sum0;
                    up = 1;
                    if ((tight == 1)) {
                        cnt = ct1;
                        total = sum1;
                        up = bv;
                    }
                    cur = 0;
                    while ((cur <= up)) {
                        if (((cur == 0) || (bn == 0))) {
                            val = ((total + ((cnt * ((cur * w) % modulus)) % modulus)) % modulus);
                            if (((tight == 1) && (cur == up))) {
                                nct1 = ((nct1 + cnt) % modulus);
                                nsum1 = ((nsum1 + val) % modulus);
                            } else {
                                nct0 = ((nct0 + cnt) % modulus);
                                nsum0 = ((nsum0 + val) % modulus);
                            }
                        }
                        cur = (cur + 1);
                    }
                    tight = (tight + 1);
                }
                ct0 = nct0;
                ct1 = nct1;
                sum0 = nsum0;
                sum1 = nsum1;
                w = (w ~/ 2);
            }
            total = ((sum0 + sum1) % modulus);
            if ((side == 0)) {
                ans = total;
            } else {
                ans = (((ans - total) + modulus) % modulus);
            }
            side = (side + 1);
        }
        return ans;
    }
}
