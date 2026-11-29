def min_set_bits(nums, k)
    bits = 0
    mx = 0
    i = 0
    size = 0
    b = 0
    ans = 0
    y = 0
    x = 0
    mask = 0
    step = 0
    base = 0
    c = 0
    counts = []
    bad = []
    bits = 1
    mx = 0
    i = 0
    while (i < nums.length)
        mx = [mx, nums[i]].max
        i = (i + 1)
    end
    while ((1 << bits) <= mx)
        bits = (bits + 1)
    end
    size = (1 << bits)
    counts = Array.new(bits, 0)
    bad = Array.new(size, 0)
    i = 0
    while (i < nums.length)
        x = nums[i]
        b = 0
        mask = 0
        while (b < bits)
            counts[b] = (counts[b] + ((x >> b) & 1))
            if (i >= k)
                counts[b] = (counts[b] - ((nums[(i - k)] >> b) & 1))
            end
            if (counts[b] == k)
                mask = (mask | (1 << b))
            end
            b = (b + 1)
        end
        if (i >= (k - 1))
            if (mask == 0)
                return (-1)
            end
            bad[mask] = 1
        end
        i = (i + 1)
    end
    b = 0
    while (b < bits)
        step = (1 << b)
        base = 0
        while (base < size)
            i = base
            while (i < (base + step))
                bad[(i + step)] = (bad[(i + step)] | bad[i])
                i = (i + 1)
            end
            base = (base + (2 * step))
        end
        b = (b + 1)
    end
    ans = bits
    y = 1
    while (y < size)
        if (bad[((size - 1) ^ y)] == 0)
            c = 0
            x = y
            while (x > 0)
                x = (x & (x - 1))
                c = (c + 1)
            end
            ans = [ans, c].min
        end
        y = (y + 1)
    end
    return ans
end
