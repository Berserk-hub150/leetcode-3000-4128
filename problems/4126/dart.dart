import "dart:math";
class Solution {
    int countValidStrings(int n, int k) {
        int modulus = 0;
        int first = 0;
        int ans = 0;
        int side = 0;
        int a = 0;
        int exp = 0;
        modulus = 1000000007;
        first = min(n, k);
        ans = 1;
        side = 0;
        while ((side < 2)) {
            a = 26;
            exp = first;
            if ((side == 1)) {
                a = 25;
                exp = (n - first);
            }
            while ((exp > 0)) {
                if (((exp % 2) == 1)) {
                    ans = ((ans * a) % modulus);
                }
                a = ((a * a) % modulus);
                exp = (exp ~/ 2);
            }
            side = (side + 1);
        }
        return ans;
    }
}
