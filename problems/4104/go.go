func countValidSubstrings(s string) int64 {
    var a int64
    var b int64
    var c int64
    var ans int64
    var i int64
    var x int64
    a = (-1)
    b = (-1)
    c = (-1)
    ans = 0
    i = 0
    for (i < int64(len(s))) {
        x = int64(s[i])
        if (x == 97) {
            a = i
        } else {
            if (x == 98) {
                b = a
            } else {
                if (x == 99) {
                    c = b
                }
            }
        }
        ans = ((ans + i) - c)
        i = (i + 1)
    }
    return ans
}
