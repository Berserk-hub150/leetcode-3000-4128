function countValidSubstrings(s: string): number {
    let a = 0;
    let b = 0;
    let c = 0;
    let ans = 0;
    let i = 0;
    let x = 0;
    a = (-1);
    b = (-1);
    c = (-1);
    ans = 0;
    i = 0;
    while ((i < s.length)) {
        x = s.charCodeAt(i);
        if ((x === 97)) {
            a = i;
        } else {
            if ((x === 98)) {
                b = a;
            } else {
                if ((x === 99)) {
                    c = b;
                }
            }
        }
        ans = ((ans + i) - c);
        i = (i + 1);
    }
    return ans;
}
