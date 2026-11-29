public class Solution {
    public System.Collections.Generic.IList<System.Collections.Generic.IList<string>> FindMismatchedSegments(string s1, string s2) {
        long n = 0;
        long count = 0;
        long i = 0;
        long j = 0;
        long[] out = null;
        n = s1.Length;
        out = new long[(int)((2L * n))];
        System.Array.Fill(out, 0L);
        count = 0L;
        i = 0L;
        while ((i < n)) {
            if ((s1[(int)(i)] == s2[(int)(i)])) {
                i = (i + 1L);
            } else {
                j = (i + 1L);
                while (((j < n) && (s1[(int)(j)] != s2[(int)(j)]))) {
                    j = (j + 1L);
                }
                out[(int)((2L * count))] = i;
                out[(int)(((2L * count) + 1L))] = j;
                count = (count + 1L);
                i = j;
            }
        }
        var result = new System.Collections.Generic.List<System.Collections.Generic.IList<string>>();
        for (int iResult=0; iResult<count; ++iResult) result.Add(new string[] {s1.Substring((int)out[2*iResult],(int)(out[2*iResult+1]-out[2*iResult])),s2.Substring((int)out[2*iResult],(int)(out[2*iResult+1]-out[2*iResult]))});
        return result;
    }
}
