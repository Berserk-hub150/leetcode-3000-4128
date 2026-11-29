import "dart:math";
class Solution {
    bool repeatedStringMatch(String a, String b, int x, int y) {
        int n = 0;
        int m = 0;
        int u = 0;
        int v = 0;
        int length = 0;
        int count = 0;
        int i = 0;
        int j = 0;
        int t = 0;
        List<int> f = [];
        n = a.length;
        m = b.length;
        u = n;
        v = m;
        while ((v > 0)) {
            t = (u % v);
            u = v;
            v = t;
        }
        length = min((m * y), ((n + m) - u));
        count = n;
        if ((length == ((n + m) - u))) {
            count = u;
        }
        count = min(count, (((n * x) - (m * y)) + 1));
        if ((count <= 0)) {
            return false;
        }
        if ((length == 0)) {
            return true;
        }
        f = List<int>.filled(length, 0);
        i = 1;
        j = 0;
        while ((i < length)) {
            while (((j > 0) && (b.codeUnitAt((i % m)) != b.codeUnitAt((j % m))))) {
                j = f[(j - 1)];
            }
            if ((b.codeUnitAt((i % m)) == b.codeUnitAt((j % m)))) {
                j = (j + 1);
            }
            f[i] = j;
            i = (i + 1);
        }
        j = 0;
        i = 0;
        while ((i < ((length + count) - 1))) {
            while (((j > 0) && (a.codeUnitAt((i % n)) != b.codeUnitAt((j % m))))) {
                j = f[(j - 1)];
            }
            if ((a.codeUnitAt((i % n)) == b.codeUnitAt((j % m)))) {
                j = (j + 1);
            }
            if ((j == length)) {
                return true;
            }
            i = (i + 1);
        }
        return false;
    }
}
