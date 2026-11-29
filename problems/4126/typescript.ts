function countValidStrings(n: number, k: number): number {
    let modulus = 0;
    let first = 0;
    let ans = 0;
    let side = 0;
    let a = 0;
    let exp = 0;
    modulus = 1000000007;
    first = Math.min(n, k);
    ans = 1;
    side = 0;
    while ((side < 2)) {
        a = 26;
        exp = first;
        if ((side === 1)) {
            a = 25;
            exp = (n - first);
        }
        while ((exp > 0)) {
            if (((exp % 2) === 1)) {
                ans = Number((BigInt(ans) * BigInt(a)) % BigInt(modulus));
            }
            a = Number((BigInt(a) * BigInt(a)) % BigInt(modulus));
            exp = Math.trunc(exp / 2);
        }
        side = (side + 1);
    }
    return ans;
}
