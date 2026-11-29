def max_revenue(positions, revenue, gap, boost)
    n = 0
    i = 0
    width = 0
    ans = 0
    base = 0
    lo = 0
    hi = 0
    left = 0
    mid = 0
    endIndex = 0
    j = 0
    k = 0
    x = []
    a = []
    sx = []
    sa = []
    pre = []
    suf = []
    n = positions.length
    x = Array.new(n, 0)
    a = Array.new(n, 0)
    i = 0
    while (i < n)
        x[i] = positions[i]
        a[i] = revenue[i]
        i = (i + 1)
    end
    sx = Array.new(n, 0)
    sa = Array.new(n, 0)
    width = 1
    while (width < n)
        base = 0
        while (base < n)
            mid = [n, (base + width)].min
            endIndex = [n, (base + (2 * width))].min
            i = base
            j = mid
            k = base
            while (k < endIndex)
                if ((j >= endIndex) || ((i < mid) && (x[i] <= x[j])))
                    sx[k] = x[i]
                    sa[k] = a[i]
                    i = (i + 1)
                else
                    sx[k] = x[j]
                    sa[k] = a[j]
                    j = (j + 1)
                end
                k = (k + 1)
            end
            base = (base + (2 * width))
        end
        i = 0
        while (i < n)
            x[i] = sx[i]
            a[i] = sa[i]
            i = (i + 1)
        end
        width = (width * 2)
    end
    pre = Array.new((n + 1), 0)
    suf = Array.new((n + 1), 0)
    i = 0
    while (i < n)
        lo = 0
        hi = i
        while (lo < hi)
            mid = ((lo + hi) / 2)
            if (x[mid] <= (x[i] - gap))
                lo = (mid + 1)
            else
                hi = mid
            end
        end
        pre[(i + 1)] = [pre[i], (a[i] + pre[lo])].max
        i = (i + 1)
    end
    i = (n - 1)
    while (i >= 0)
        lo = (i + 1)
        hi = n
        while (lo < hi)
            mid = ((lo + hi) / 2)
            if (x[mid] < (x[i] + gap))
                lo = (mid + 1)
            else
                hi = mid
            end
        end
        suf[i] = [suf[(i + 1)], (a[i] + suf[lo])].max
        i = (i - 1)
    end
    ans = pre[n]
    i = 0
    while (i < n)
        lo = 0
        hi = i
        while (lo < hi)
            mid = ((lo + hi) / 2)
            if (x[mid] <= (x[i] - (2 * gap)))
                lo = (mid + 1)
            else
                hi = mid
            end
        end
        left = lo
        lo = (i + 1)
        hi = n
        while (lo < hi)
            mid = ((lo + hi) / 2)
            if (x[mid] < (x[i] + (2 * gap)))
                lo = (mid + 1)
            else
                hi = mid
            end
        end
        ans = [ans, ((pre[left] + (a[i] * boost)) + suf[lo])].max
        i = (i + 1)
    end
    return ans
end
