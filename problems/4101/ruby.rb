def find_disappeared_numbers(nums, lower, upper)
    n = 0
    i = 0
    zwidth = 0
    count = 0
    pre = 0
    zbase = 0
    zi = 0
    x = 0
    zmid = 0
    zend = 0
    zj = 0
    zk = 0
    a = []
    scratch = []
    out = []
    n = nums.length
    a = Array.new(n, 0)
    i = 0
    while (i < n)
        a[i] = nums[i]
        i = (i + 1)
    end
    scratch = Array.new(n, 0)
    zwidth = 1
    while (zwidth < n)
        zbase = 0
        while (zbase < n)
            zmid = [n, (zbase + zwidth)].min
            zend = [n, (zbase + (2 * zwidth))].min
            zi = zbase
            zj = zmid
            zk = zbase
            while (zk < zend)
                if ((zj >= zend) || ((zi < zmid) && (a[zi] <= a[zj])))
                    scratch[zk] = a[zi]
                    zi = (zi + 1)
                else
                    scratch[zk] = a[zj]
                    zj = (zj + 1)
                end
                zk = (zk + 1)
            end
            zbase = (zbase + (2 * zwidth))
        end
        zi = 0
        while (zi < n)
            a[zi] = scratch[zi]
            zi = (zi + 1)
        end
        zwidth = (zwidth * 2)
    end
    out = Array.new((2 * (n + 1)), 0)
    count = 0
    pre = lower
    i = 0
    while (i < n)
        x = a[i]
        if ((x >= lower) && (x <= upper))
            if (x > pre)
                out[(2 * count)] = pre
                out[((2 * count) + 1)] = (x - 1)
                count = (count + 1)
            end
            pre = [pre, (x + 1)].max
        end
        i = (i + 1)
    end
    if (pre <= upper)
        out[(2 * count)] = pre
        out[((2 * count) + 1)] = upper
        count = (count + 1)
    end
    return Array.new(count) { |iResult| [out[2*iResult],out[2*iResult+1]] }
end
