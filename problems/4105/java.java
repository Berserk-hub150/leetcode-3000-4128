class Solution {
    public boolean repeatedStringMatch(String a, String b, int x, int y) {
        long n = 0;
        long m = 0;
        long u = 0;
        long v = 0;
        long length = 0;
        long count = 0;
        long i = 0;
        long j = 0;
        long t = 0;
        long[] f = null;
        n = a.length();
        m = b.length();
        u = n;
        v = m;
        while ((v > 0L)) {
            t = (u % v);
            u = v;
            v = t;
        }
        length = Math.min((m * y), ((n + m) - u));
        count = n;
        if ((length == ((n + m) - u))) {
            count = u;
        }
        count = Math.min(count, (((n * x) - (m * y)) + 1L));
        if ((count <= 0L)) {
            return false;
        }
        if ((length == 0L)) {
            return true;
        }
        f = new long[(int)(length)];
        java.util.Arrays.fill(f, 0L);
        i = 1L;
        j = 0L;
        while ((i < length)) {
            while (((j > 0L) && (b.charAt((int)((i % m))) != b.charAt((int)((j % m)))))) {
                j = f[(int)((j - 1L))];
            }
            if ((b.charAt((int)((i % m))) == b.charAt((int)((j % m))))) {
                j = (j + 1L);
            }
            f[(int)(i)] = j;
            i = (i + 1L);
        }
        j = 0L;
        i = 0L;
        while ((i < ((length + count) - 1L))) {
            while (((j > 0L) && (a.charAt((int)((i % n))) != b.charAt((int)((j % m)))))) {
                j = f[(int)((j - 1L))];
            }
            if ((a.charAt((int)((i % n))) == b.charAt((int)((j % m))))) {
                j = (j + 1L);
            }
            if ((j == length)) {
                return true;
            }
            i = (i + 1L);
        }
        return false;
    }
}
