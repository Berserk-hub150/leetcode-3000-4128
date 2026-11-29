import "dart:math";
class Solution {
    bool canRemoveAll(List<int> types, List<int> colors, List<int> groupSize) {
        int n = 0;
        int top = 0;
        int i = 0;
        int t = 0;
        int c = 0;
        List<int> st = [];
        List<int> sc = [];
        List<int> counts = [];
        n = types.length;
        st = List<int>.filled(n, 0);
        sc = List<int>.filled(n, 0);
        counts = List<int>.filled(n, 0);
        top = 0;
        i = 0;
        while ((i < n)) {
            t = types[i];
            c = colors[i];
            if (((top == 0) || (st[(top - 1)] != t) || (sc[(top - 1)] != c))) {
                st[top] = t;
                sc[top] = c;
                counts[top] = 0;
                top = (top + 1);
            }
            counts[(top - 1)] = (counts[(top - 1)] + 1);
            if ((counts[(top - 1)] == groupSize[t])) {
                top = (top - 1);
            }
            i = (i + 1);
        }
        return (top == 0);
    }
}
