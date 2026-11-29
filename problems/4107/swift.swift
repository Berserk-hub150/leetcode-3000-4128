class Solution {
    func countSuffix(_ nums: [Int], _ target: [Int]) -> Int {
        var n = 0
        var i = 0
        var zawidth = 0
        var zbwidth = 0
        var hi = 0
        var lo = 0
        var zabase = 0
        var zai = 0
        var zbbase = 0
        var zbi = 0
        var zamid = 0
        var zaend = 0
        var zaj = 0
        var zak = 0
        var zbmid = 0
        var zbend = 0
        var zbj = 0
        var zbk = 0
        var a: [Int] = []
        var b: [Int] = []
        var scratchA: [Int] = []
        var scratchB: [Int] = []
        n = nums.count
        a = Array(repeating: 0, count: n)
        b = Array(repeating: 0, count: n)
        i = 0
        while (i < n) {
            a[i] = nums[i]
            b[i] = target[i]
            i = (i + 1)
        }
        scratchA = Array(repeating: 0, count: n)
        zawidth = 1
        while (zawidth < n) {
            zabase = 0
            while (zabase < n) {
                zamid = min(n, (zabase + zawidth))
                zaend = min(n, (zabase + (2 * zawidth)))
                zai = zabase
                zaj = zamid
                zak = zabase
                while (zak < zaend) {
                    if ((zaj >= zaend) || ((zai < zamid) && (a[zai] <= a[zaj]))) {
                        scratchA[zak] = a[zai]
                        zai = (zai + 1)
                    } else {
                        scratchA[zak] = a[zaj]
                        zaj = (zaj + 1)
                    }
                    zak = (zak + 1)
                }
                zabase = (zabase + (2 * zawidth))
            }
            zai = 0
            while (zai < n) {
                a[zai] = scratchA[zai]
                zai = (zai + 1)
            }
            zawidth = (zawidth * 2)
        }
        scratchB = Array(repeating: 0, count: n)
        zbwidth = 1
        while (zbwidth < n) {
            zbbase = 0
            while (zbbase < n) {
                zbmid = min(n, (zbbase + zbwidth))
                zbend = min(n, (zbbase + (2 * zbwidth)))
                zbi = zbbase
                zbj = zbmid
                zbk = zbbase
                while (zbk < zbend) {
                    if ((zbj >= zbend) || ((zbi < zbmid) && (b[zbi] <= b[zbj]))) {
                        scratchB[zbk] = b[zbi]
                        zbi = (zbi + 1)
                    } else {
                        scratchB[zbk] = b[zbj]
                        zbj = (zbj + 1)
                    }
                    zbk = (zbk + 1)
                }
                zbbase = (zbbase + (2 * zbwidth))
            }
            zbi = 0
            while (zbi < n) {
                b[zbi] = scratchB[zbi]
                zbi = (zbi + 1)
            }
            zbwidth = (zbwidth * 2)
        }
        i = 0
        while (i < n) {
            if (a[i] != b[i]) {
                return 0
            }
            i = (i + 1)
        }
        hi = (n - 1)
        i = 0
        while (i < n) {
            if (nums[i] != target[i]) {
                hi = i
                break
            }
            i = (i + 1)
        }
        lo = 0
        i = (n - 1)
        while (i > 0) {
            if (target[(i - 1)] < target[i]) {
                lo = i
                break
            }
            i = (i - 1)
        }
        return max(0, ((hi - lo) + 1))
    }
}
