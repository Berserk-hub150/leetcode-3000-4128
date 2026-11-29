var countValidPrefixes = function(s) {
    let b = 0, ans = 0;
    for (const c of s) {
        b += c === '1' ? 1 : -1;
        if (Math.abs(b) <= 1) ++ans;
    }
    return ans;
};
