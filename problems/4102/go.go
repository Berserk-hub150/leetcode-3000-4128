func countValidSubstrings(s string) int64 {
    var ans int64
    var last int64
    var i int64
    ans = 0
    last = (-1)
    i = 0
    for (i < int64(len(s))) {
        if ((i >= 2) && (int64(s[(i - 2)]) == 97) && (int64(s[(i - 1)]) == 98) && (int64(s[i]) == 99)) {
            last = (i - 2)
        }
        ans = ((ans + i) - last)
        i = (i + 1)
    }
    return ans
}
