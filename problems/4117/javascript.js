function minRange(a, b, c) {
    let lo = 0;
    let hi = 0;
    let mid = 0;
    lo = Math.min(a, Math.min(b, c));
    hi = Math.max(a, Math.max(b, c));
    mid = ((((a + b) + c) - lo) - hi);
    return Math.min((hi - lo), mid);
}
