def min_cost(nums)
    n = 0
    even = 0
    odd = 0
    i = 0
    x = 0
    newEven = 0
    n = nums.length
    even = 0
    odd = 9000000000000000
    i = 1
    while ((i + 1) < n)
        x = nums[i]
        newEven = [even, (odd + x)].min
        odd = [odd, (even + x)].min
        even = newEven
        i = (i + 1)
    end
    return ((nums[0] + nums[(n - 1)]) + even)
end
