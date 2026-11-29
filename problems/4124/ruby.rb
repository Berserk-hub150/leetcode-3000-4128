def min_operations(nums)
    n = 0
    side = 0
    ans = 0
    i = 0
    top = 0
    cost = 0
    j = 0
    v = 0
    x = 0
    t = 0
    last = 0
    pos = 0
    child = 0
    par = 0
    lc = []
    lh = []
    rc = []
    rh = []
    heap = []
    n = nums.length
    if (n < 3)
        return (-1)
    end
    lc = Array.new(n, 0)
    lh = Array.new(n, 0)
    rc = Array.new(n, 0)
    rh = Array.new(n, 0)
    heap = Array.new(((2 * n) + 2), 0)
    side = 0
    while (side < 2)
        top = 0
        cost = 0
        i = 0
        while (i < n)
            j = i
            if (side == 1)
                j = ((n - 1) - i)
            end
            v = (nums[j] - i)
            x = [1, v].max
            cost = ((cost + x) - v)
            t = 0
            while (t < 2)
                pos = top
                top = (top + 1)
                while (pos > 0)
                    par = ((pos - 1) / 2)
                    if (heap[par] >= x)
                        break
                    end
                    heap[pos] = heap[par]
                    pos = par
                end
                heap[pos] = x
                t = (t + 1)
            end
            cost = ((cost + heap[0]) - x)
            top = (top - 1)
            last = heap[top]
            pos = 0
            while (((2 * pos) + 1) < top)
                child = ((2 * pos) + 1)
                if (((child + 1) < top) && (heap[(child + 1)] > heap[child]))
                    child = (child + 1)
                end
                if (heap[child] <= last)
                    break
                end
                heap[pos] = heap[child]
                pos = child
            end
            heap[pos] = last
            if (side == 0)
                lc[j] = cost
                lh[j] = (heap[0] + i)
            else
                rc[j] = cost
                rh[j] = (heap[0] + i)
            end
            i = (i + 1)
        end
        side = (side + 1)
    end
    ans = 9223372036854775807
    i = 1
    while ((i + 1) < n)
        ans = [ans, ((lc[(i - 1)] + rc[(i + 1)]) + [0, (([lh[(i - 1)], rh[(i + 1)]].max + 1) - nums[i])].max)].min
        i = (i + 1)
    end
    return ans
end
