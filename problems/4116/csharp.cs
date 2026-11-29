public class Solution {
    public string[] AssignUmbrella(int[] rain) {
        long n = 0;
        long a = 0;
        long b = 0;
        long i = 0;
        long[] out = null;
        n = rain.Length;
        out = new long[(int)(n)];
        System.Array.Fill(out, 0L);
        a = 0L;
        b = 0L;
        i = 0L;
        while ((i < n)) {
            if ((rain[(int)(i)] == 0L)) {
                out[(int)(i)] = 0L;
            } else {
                if (((a <= b) && ((i + 1L) < n) && (rain[(int)((i + 1L))] == 1L))) {
                    out[(int)(i)] = 1L;
                    a = (a + 1L);
                } else {
                    out[(int)(i)] = 2L;
                    b = (b + 1L);
                }
            }
            i = (i + 1L);
        }
        string[] result = new string[(int)n];
        for (int iResult=0; iResult<n; ++iResult) result[iResult] = new string[]{"None","Alice","Bob"}[(int)out[iResult]];
        return result;
    }
}
