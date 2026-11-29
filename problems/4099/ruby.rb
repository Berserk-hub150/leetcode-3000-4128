def min_operations(nums, locked, k)
    n = 0
    inv = 0
    i = 0
    cnt = 0
    mx = 0
    start = 0
    x = 0
    j = 0
    bit = []
    n = nums.length
    bit = Array.new((n + 1), 0)
    inv = 0
    i = (n - 1)
    while (i >= 0)
        x = (nums[i] - 1)
        while (x > 0)
            inv = (inv + bit[x])
            x = (x - (x & (-x)))
        end
        x = nums[i]
        while (x <= n)
            bit[x] = (bit[x] + 1)
            x = (x + (x & (-x)))
        end
        i = (i - 1)
    end
    cnt = 0
    mx = 0
    start = 0
    i = 0
    while (i < n)
        mx = [mx, nums[i]].max
        if (mx == (i + 1))
            if (i > start)
                j = start
                while (j <= i)
                    cnt = (cnt + locked[j])
                    j = (j + 1)
                end
            end
            start = (i + 1)
        end
        i = (i + 1)
    end
    if (cnt > k)
        return (-1)
    end
    return (cnt + inv)
end
