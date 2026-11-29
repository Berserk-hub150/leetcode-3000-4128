import "dart:math";
class Solution {
    List<List<String>> findMismatchedSegments(String s1, String s2) {
        int n = 0;
        int count = 0;
        int i = 0;
        int j = 0;
        List<int> out = [];
        n = s1.length;
        out = List<int>.filled((2 * n), 0);
        count = 0;
        i = 0;
        while ((i < n)) {
            if ((s1.codeUnitAt(i) == s2.codeUnitAt(i))) {
                i = (i + 1);
            } else {
                j = (i + 1);
                while (((j < n) && (s1.codeUnitAt(j) != s2.codeUnitAt(j)))) {
                    j = (j + 1);
                }
                out[(2 * count)] = i;
                out[((2 * count) + 1)] = j;
                count = (count + 1);
                i = j;
            }
        }
        return List<List<String>>.generate(count, (iResult) => [s1.substring(out[2*iResult],out[2*iResult+1]),s2.substring(out[2*iResult],out[2*iResult+1])]);
    }
}
