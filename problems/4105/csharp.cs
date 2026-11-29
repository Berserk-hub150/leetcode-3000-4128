public class Solution {
    public bool RepeatedStringMatch(string a, string b, int x, int y) {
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
        n = a.Length;
        m = b.Length;
        u = n;
        v = m;
        while ((v > 0L)) {
            t = (u % v);
            u = v;
            v = t;
        }
        length = System.Math.Min((m * y), ((n + m) - u));
        count = n;
        if ((length == ((n + m) - u))) {
            count = u;
        }
        count = System.Math.Min(count, (((n * x) - (m * y)) + 1L));
        if ((count <= 0L)) {
            return false;
        }
        if ((length == 0L)) {
            return true;
        }
        f = new long[(int)(length)];
        System.Array.Fill(f, 0L);
        i = 1L;
        j = 0L;
        while ((i < length)) {
            while (((j > 0L) && (b[(int)((i % m))] != b[(int)((j % m))]))) {
                j = f[(int)((j - 1L))];
            }
            if ((b[(int)((i % m))] == b[(int)((j % m))])) {
                j = (j + 1L);
            }
            f[(int)(i)] = j;
            i = (i + 1L);
        }
        j = 0L;
        i = 0L;
        while ((i < ((length + count) - 1L))) {
            while (((j > 0L) && (a[(int)((i % n))] != b[(int)((j % m))]))) {
                j = f[(int)((j - 1L))];
            }
            if ((a[(int)((i % n))] == b[(int)((j % m))])) {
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
