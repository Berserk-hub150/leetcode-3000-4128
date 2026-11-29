def min_cost(nums)
    n = 0
    ans = 0
    l = 0
    r = 0
    x = 0
    n = nums.length
    ans = 9000000000000000
    l = 0
    r = 0
    while (r < n)
        x = nums[r]
        if ((r == (n - 1)) || (x != nums[(r + 1)]))
            if ((r > 0) && (l < (n - 1)))
                ans = [ans, ((((l + n) - r) - 1) * x)].min
            end
            l = (r + 1)
        end
        r = (r + 1)
    end
    return ans
end
