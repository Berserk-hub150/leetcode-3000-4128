def range_weighted_sum(nums, queries)
    n = 0
    i = 0
    count = 0
    q = 0
    j = 0
    d = 0
    wd = 0
    op = 0
    l = 0
    r = 0
    p = 0
    total = 0
    a = []
    s = []
    w = []
    out = []
    n = nums.length
    a = Array.new(n, 0)
    s = Array.new((n + 1), 0)
    w = Array.new((n + 1), 0)
    i = 0
    while (i < n)
        a[i] = nums[i]
        j = (i + 1)
        d = a[i]
        wd = (j * d)
        while (j <= n)
            s[j] = (s[j] + d)
            w[j] = (w[j] + wd)
            j = (j + (j & (-j)))
        end
        i = (i + 1)
    end
    out = Array.new(queries.length, 0)
    count = 0
    q = 0
    while (q < queries.length)
        op = queries[q][0]
        l = queries[q][1]
        r = queries[q][2]
        if (op == 1)
            d = (r - a[l])
            a[l] = r
            j = (l + 1)
            wd = (j * d)
            while (j <= n)
                s[j] = (s[j] + d)
                w[j] = (w[j] + wd)
                j = (j + (j & (-j)))
            end
        else
            p = 0
            total = 0
            j = (r + 1)
            while (j > 0)
                p = (p + s[j])
                total = (total + w[j])
                j = (j - (j & (-j)))
            end
            j = l
            while (j > 0)
                p = (p - s[j])
                total = (total - w[j])
                j = (j - (j & (-j)))
            end
            out[count] = (total - (l * p))
            count = (count + 1)
        end
        q = (q + 1)
    end
    return out.take(count)
end
