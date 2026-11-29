public class Solution {
    public int CountSuffix(int[] nums, int[] target) {
        long n = 0;
        long i = 0;
        long zawidth = 0;
        long zbwidth = 0;
        long hi = 0;
        long lo = 0;
        long zabase = 0;
        long zai = 0;
        long zbbase = 0;
        long zbi = 0;
        long zamid = 0;
        long zaend = 0;
        long zaj = 0;
        long zak = 0;
        long zbmid = 0;
        long zbend = 0;
        long zbj = 0;
        long zbk = 0;
        long[] a = null;
        long[] b = null;
        long[] scratchA = null;
        long[] scratchB = null;
        n = nums.Length;
        a = new long[(int)(n)];
        System.Array.Fill(a, 0L);
        b = new long[(int)(n)];
        System.Array.Fill(b, 0L);
        i = 0L;
        while ((i < n)) {
            a[(int)(i)] = nums[(int)(i)];
            b[(int)(i)] = target[(int)(i)];
            i = (i + 1L);
        }
        scratchA = new long[(int)(n)];
        System.Array.Fill(scratchA, 0L);
        zawidth = 1L;
        while ((zawidth < n)) {
            zabase = 0L;
            while ((zabase < n)) {
                zamid = System.Math.Min(n, (zabase + zawidth));
                zaend = System.Math.Min(n, (zabase + (2L * zawidth)));
                zai = zabase;
                zaj = zamid;
                zak = zabase;
                while ((zak < zaend)) {
                    if (((zaj >= zaend) || ((zai < zamid) && (a[(int)(zai)] <= a[(int)(zaj)])))) {
                        scratchA[(int)(zak)] = a[(int)(zai)];
                        zai = (zai + 1L);
                    } else {
                        scratchA[(int)(zak)] = a[(int)(zaj)];
                        zaj = (zaj + 1L);
                    }
                    zak = (zak + 1L);
                }
                zabase = (zabase + (2L * zawidth));
            }
            zai = 0L;
            while ((zai < n)) {
                a[(int)(zai)] = scratchA[(int)(zai)];
                zai = (zai + 1L);
            }
            zawidth = (zawidth * 2L);
        }
        scratchB = new long[(int)(n)];
        System.Array.Fill(scratchB, 0L);
        zbwidth = 1L;
        while ((zbwidth < n)) {
            zbbase = 0L;
            while ((zbbase < n)) {
                zbmid = System.Math.Min(n, (zbbase + zbwidth));
                zbend = System.Math.Min(n, (zbbase + (2L * zbwidth)));
                zbi = zbbase;
                zbj = zbmid;
                zbk = zbbase;
                while ((zbk < zbend)) {
                    if (((zbj >= zbend) || ((zbi < zbmid) && (b[(int)(zbi)] <= b[(int)(zbj)])))) {
                        scratchB[(int)(zbk)] = b[(int)(zbi)];
                        zbi = (zbi + 1L);
                    } else {
                        scratchB[(int)(zbk)] = b[(int)(zbj)];
                        zbj = (zbj + 1L);
                    }
                    zbk = (zbk + 1L);
                }
                zbbase = (zbbase + (2L * zbwidth));
            }
            zbi = 0L;
            while ((zbi < n)) {
                b[(int)(zbi)] = scratchB[(int)(zbi)];
                zbi = (zbi + 1L);
            }
            zbwidth = (zbwidth * 2L);
        }
        i = 0L;
        while ((i < n)) {
            if ((a[(int)(i)] != b[(int)(i)])) {
                return (int)(0L);
            }
            i = (i + 1L);
        }
        hi = (n - 1L);
        i = 0L;
        while ((i < n)) {
            if ((nums[(int)(i)] != target[(int)(i)])) {
                hi = i;
                break;
            }
            i = (i + 1L);
        }
        lo = 0L;
        i = (n - 1L);
        while ((i > 0L)) {
            if ((target[(int)((i - 1L))] < target[(int)(i)])) {
                lo = i;
                break;
            }
            i = (i - 1L);
        }
        return (int)(System.Math.Max(0L, ((hi - lo) + 1L)));
    }
}
