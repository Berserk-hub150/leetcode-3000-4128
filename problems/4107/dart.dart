import "dart:math";
class Solution {
    int countSuffix(List<int> nums, List<int> target) {
        int n = 0;
        int i = 0;
        int zawidth = 0;
        int zbwidth = 0;
        int hi = 0;
        int lo = 0;
        int zabase = 0;
        int zai = 0;
        int zbbase = 0;
        int zbi = 0;
        int zamid = 0;
        int zaend = 0;
        int zaj = 0;
        int zak = 0;
        int zbmid = 0;
        int zbend = 0;
        int zbj = 0;
        int zbk = 0;
        List<int> a = [];
        List<int> b = [];
        List<int> scratchA = [];
        List<int> scratchB = [];
        n = nums.length;
        a = List<int>.filled(n, 0);
        b = List<int>.filled(n, 0);
        i = 0;
        while ((i < n)) {
            a[i] = nums[i];
            b[i] = target[i];
            i = (i + 1);
        }
        scratchA = List<int>.filled(n, 0);
        zawidth = 1;
        while ((zawidth < n)) {
            zabase = 0;
            while ((zabase < n)) {
                zamid = min(n, (zabase + zawidth));
                zaend = min(n, (zabase + (2 * zawidth)));
                zai = zabase;
                zaj = zamid;
                zak = zabase;
                while ((zak < zaend)) {
                    if (((zaj >= zaend) || ((zai < zamid) && (a[zai] <= a[zaj])))) {
                        scratchA[zak] = a[zai];
                        zai = (zai + 1);
                    } else {
                        scratchA[zak] = a[zaj];
                        zaj = (zaj + 1);
                    }
                    zak = (zak + 1);
                }
                zabase = (zabase + (2 * zawidth));
            }
            zai = 0;
            while ((zai < n)) {
                a[zai] = scratchA[zai];
                zai = (zai + 1);
            }
            zawidth = (zawidth * 2);
        }
        scratchB = List<int>.filled(n, 0);
        zbwidth = 1;
        while ((zbwidth < n)) {
            zbbase = 0;
            while ((zbbase < n)) {
                zbmid = min(n, (zbbase + zbwidth));
                zbend = min(n, (zbbase + (2 * zbwidth)));
                zbi = zbbase;
                zbj = zbmid;
                zbk = zbbase;
                while ((zbk < zbend)) {
                    if (((zbj >= zbend) || ((zbi < zbmid) && (b[zbi] <= b[zbj])))) {
                        scratchB[zbk] = b[zbi];
                        zbi = (zbi + 1);
                    } else {
                        scratchB[zbk] = b[zbj];
                        zbj = (zbj + 1);
                    }
                    zbk = (zbk + 1);
                }
                zbbase = (zbbase + (2 * zbwidth));
            }
            zbi = 0;
            while ((zbi < n)) {
                b[zbi] = scratchB[zbi];
                zbi = (zbi + 1);
            }
            zbwidth = (zbwidth * 2);
        }
        i = 0;
        while ((i < n)) {
            if ((a[i] != b[i])) {
                return 0;
            }
            i = (i + 1);
        }
        hi = (n - 1);
        i = 0;
        while ((i < n)) {
            if ((nums[i] != target[i])) {
                hi = i;
                break;
            }
            i = (i + 1);
        }
        lo = 0;
        i = (n - 1);
        while ((i > 0)) {
            if ((target[(i - 1)] < target[i])) {
                lo = i;
                break;
            }
            i = (i - 1);
        }
        return max(0, ((hi - lo) + 1));
    }
}
