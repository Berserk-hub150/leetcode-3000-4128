def count_consistent(nums)
    n = 0
    ans = 0
    i = 0
    a = 0
    b = 0
    j = 0
    n = nums.length
    ans = 0
    i = 0
    while (i < n)
        a = nums[i]
        b = a
        j = i
        while (j < n)
            a = (a & nums[j])
            b = [b, nums[j]].min
            if (a == b)
                ans = (ans + 1)
            end
            j = (j + 1)
        end
        i = (i + 1)
    end
    return ans
end
