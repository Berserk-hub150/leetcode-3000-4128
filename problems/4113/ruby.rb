def max_difference(nums)
    n = 0
    next1 = 0
    next2 = 0
    i = 0
    x = 0
    v = 0
    s = 0
    t = 0
    n = nums.length
    next1 = 0
    next2 = 0
    i = (n - 1)
    while (i >= 0)
        x = nums[i]
        v = (x + next1)
        if ((x % 3) == 0)
            v = (x - next1)
        end
        if ((i + 1) < n)
            s = (x + nums[(i + 1)])
            t = (s + next2)
            if ((s % 3) == 0)
                t = (s - next2)
            end
            v = [v, t].max
        end
        next2 = next1
        next1 = v
        i = (i - 1)
    end
    return next1
end
