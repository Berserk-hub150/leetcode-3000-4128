import "dart:math";
class Solution {
    List<String> assignUmbrella(List<int> rain) {
        int n = 0;
        int a = 0;
        int b = 0;
        int i = 0;
        List<int> out = [];
        n = rain.length;
        out = List<int>.filled(n, 0);
        a = 0;
        b = 0;
        i = 0;
        while ((i < n)) {
            if ((rain[i] == 0)) {
                out[i] = 0;
            } else {
                if (((a <= b) && ((i + 1) < n) && (rain[(i + 1)] == 1))) {
                    out[i] = 1;
                    a = (a + 1);
                } else {
                    out[i] = 2;
                    b = (b + 1);
                }
            }
            i = (i + 1);
        }
        return List<String>.generate(n, (iResult) => ["None","Alice","Bob"][out[iResult]]);
    }
}
