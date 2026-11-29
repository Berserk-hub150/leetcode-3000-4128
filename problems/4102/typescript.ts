function countValidSubstrings(s: string): number {
    let ans = 0;
    let last = 0;
    let i = 0;
    ans = 0;
    last = (-1);
    i = 0;
    while ((i < s.length)) {
        if (((i >= 2) && (s.charCodeAt((i - 2)) === 97) && (s.charCodeAt((i - 1)) === 98) && (s.charCodeAt(i) === 99))) {
            last = (i - 2);
        }
        ans = ((ans + i) - last);
        i = (i + 1);
    }
    return ans;
}
