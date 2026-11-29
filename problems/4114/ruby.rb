def count_consistent(nums)
    n = 0
    top = 0
    i = 0
    ans = 0
    x = 0
    right = 0
    left = []
    st = []
    n = nums.length
    left = Array.new(n, (-1))
    st = Array.new(n, 0)
    top = 0
    i = 0
    while (i < n)
        x = nums[i]
        while ((top > 0) && ((nums[st[(top - 1)]] & x) == x))
            top = (top - 1)
        end
        if (top > 0)
            left[i] = st[(top - 1)]
        end
        st[top] = i
        top = (top + 1)
        i = (i + 1)
    end
    top = 0
    ans = 0
    i = (n - 1)
    while (i >= 0)
        x = nums[i]
        while ((top > 0) && (nums[st[(top - 1)]] != x) && ((nums[st[(top - 1)]] & x) == x))
            top = (top - 1)
        end
        right = n
        if (top > 0)
            right = st[(top - 1)]
        end
        ans = (ans + ((i - left[i]) * (right - i)))
        st[top] = i
        top = (top + 1)
        i = (i - 1)
    end
    return ans
end
