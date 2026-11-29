def min_range(a, b, c)
    lo = 0
    hi = 0
    mid = 0
    lo = [a, [b, c].min].min
    hi = [a, [b, c].max].max
    mid = ((((a + b) + c) - lo) - hi)
    return [(hi - lo), mid].min
end
