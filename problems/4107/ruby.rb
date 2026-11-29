def count_suffix(nums, target)
    n = 0
    i = 0
    zawidth = 0
    zbwidth = 0
    hi = 0
    lo = 0
    zabase = 0
    zai = 0
    zbbase = 0
    zbi = 0
    zamid = 0
    zaend = 0
    zaj = 0
    zak = 0
    zbmid = 0
    zbend = 0
    zbj = 0
    zbk = 0
    a = []
    b = []
    scratchA = []
    scratchB = []
    n = nums.length
    a = Array.new(n, 0)
    b = Array.new(n, 0)
    i = 0
    while (i < n)
        a[i] = nums[i]
        b[i] = target[i]
        i = (i + 1)
    end
    scratchA = Array.new(n, 0)
    zawidth = 1
    while (zawidth < n)
        zabase = 0
        while (zabase < n)
            zamid = [n, (zabase + zawidth)].min
            zaend = [n, (zabase + (2 * zawidth))].min
            zai = zabase
            zaj = zamid
            zak = zabase
            while (zak < zaend)
                if ((zaj >= zaend) || ((zai < zamid) && (a[zai] <= a[zaj])))
                    scratchA[zak] = a[zai]
                    zai = (zai + 1)
                else
                    scratchA[zak] = a[zaj]
                    zaj = (zaj + 1)
                end
                zak = (zak + 1)
            end
            zabase = (zabase + (2 * zawidth))
        end
        zai = 0
        while (zai < n)
            a[zai] = scratchA[zai]
            zai = (zai + 1)
        end
        zawidth = (zawidth * 2)
    end
    scratchB = Array.new(n, 0)
    zbwidth = 1
    while (zbwidth < n)
        zbbase = 0
        while (zbbase < n)
            zbmid = [n, (zbbase + zbwidth)].min
            zbend = [n, (zbbase + (2 * zbwidth))].min
            zbi = zbbase
            zbj = zbmid
            zbk = zbbase
            while (zbk < zbend)
                if ((zbj >= zbend) || ((zbi < zbmid) && (b[zbi] <= b[zbj])))
                    scratchB[zbk] = b[zbi]
                    zbi = (zbi + 1)
                else
                    scratchB[zbk] = b[zbj]
                    zbj = (zbj + 1)
                end
                zbk = (zbk + 1)
            end
            zbbase = (zbbase + (2 * zbwidth))
        end
        zbi = 0
        while (zbi < n)
            b[zbi] = scratchB[zbi]
            zbi = (zbi + 1)
        end
        zbwidth = (zbwidth * 2)
    end
    i = 0
    while (i < n)
        if (a[i] != b[i])
            return 0
        end
        i = (i + 1)
    end
    hi = (n - 1)
    i = 0
    while (i < n)
        if (nums[i] != target[i])
            hi = i
            break
        end
        i = (i + 1)
    end
    lo = 0
    i = (n - 1)
    while (i > 0)
        if (target[(i - 1)] < target[i])
            lo = i
            break
        end
        i = (i - 1)
    end
    return [0, ((hi - lo) + 1)].max
end
