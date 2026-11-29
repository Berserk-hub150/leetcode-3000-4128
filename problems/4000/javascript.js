var largestInteger = function(n, s) {
    if (s > 9 * n) return -1;
    const full = Math.floor(s / 9), rest = s % 9;
    return Number(("9".repeat(full) + (rest ? String(rest) : "")).padEnd(n, "0"));
};
