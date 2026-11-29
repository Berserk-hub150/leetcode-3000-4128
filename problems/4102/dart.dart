import "dart:math";
class Solution {
    int countValidSubstrings(String s) {
        int ans = 0;
        int last = 0;
        int i = 0;
        ans = 0;
        last = (-1);
        i = 0;
        while ((i < s.length)) {
            if (((i >= 2) && (s.codeUnitAt((i - 2)) == 97) && (s.codeUnitAt((i - 1)) == 98) && (s.codeUnitAt(i) == 99))) {
                last = (i - 2);
            }
            ans = ((ans + i) - last);
            i = (i + 1);
        }
        return ans;
    }
}
