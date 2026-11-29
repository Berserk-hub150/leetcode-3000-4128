class Solution {
    public boolean canRemoveAll(int[] types, int[] colors, int[] groupSize) {
        long n = 0;
        long top = 0;
        long i = 0;
        long t = 0;
        long c = 0;
        long[] st = null;
        long[] sc = null;
        long[] counts = null;
        n = types.length;
        st = new long[(int)(n)];
        java.util.Arrays.fill(st, 0L);
        sc = new long[(int)(n)];
        java.util.Arrays.fill(sc, 0L);
        counts = new long[(int)(n)];
        java.util.Arrays.fill(counts, 0L);
        top = 0L;
        i = 0L;
        while ((i < n)) {
            t = types[(int)(i)];
            c = colors[(int)(i)];
            if (((top == 0L) || (st[(int)((top - 1L))] != t) || (sc[(int)((top - 1L))] != c))) {
                st[(int)(top)] = t;
                sc[(int)(top)] = c;
                counts[(int)(top)] = 0L;
                top = (top + 1L);
            }
            counts[(int)((top - 1L))] = (counts[(int)((top - 1L))] + 1L);
            if ((counts[(int)((top - 1L))] == groupSize[(int)(t)])) {
                top = (top - 1L);
            }
            i = (i + 1L);
        }
        return (top == 0L);
    }
}
