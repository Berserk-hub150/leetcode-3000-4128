import "dart:math";
class Solution {
    int countValidSubstrings(String s) {
        int a = 0;
        int b = 0;
        int c = 0;
        int ans = 0;
        int i = 0;
        int x = 0;
        a = (-1);
        b = (-1);
        c = (-1);
        ans = 0;
        i = 0;
        while ((i < s.length)) {
            x = s.codeUnitAt(i);
            if ((x == 97)) {
                a = i;
            } else {
                if ((x == 98)) {
                    b = a;
                } else {
                    if ((x == 99)) {
                        c = b;
                    }
                }
            }
            ans = ((ans + i) - c);
            i = (i + 1);
        }
        return ans;
    }
}
