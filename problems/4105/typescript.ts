function repeatedStringMatch(a: string, b: string, x: number, y: number): boolean {
    let n = 0;
    let m = 0;
    let u = 0;
    let v = 0;
    let length = 0;
    let count = 0;
    let i = 0;
    let j = 0;
    let t = 0;
    let f: number[] = [];
    n = a.length;
    m = b.length;
    u = n;
    v = m;
    while ((v > 0)) {
        t = (u % v);
        u = v;
        v = t;
    }
    length = Math.min((m * y), ((n + m) - u));
    count = n;
    if ((length === ((n + m) - u))) {
        count = u;
    }
    count = Math.min(count, (((n * x) - (m * y)) + 1));
    if ((count <= 0)) {
        return false;
    }
    if ((length === 0)) {
        return true;
    }
    f = Array(length).fill(0);
    i = 1;
    j = 0;
    while ((i < length)) {
        while (((j > 0) && (b.charCodeAt((i % m)) !== b.charCodeAt((j % m))))) {
            j = f[(j - 1)];
        }
        if ((b.charCodeAt((i % m)) === b.charCodeAt((j % m)))) {
            j = (j + 1);
        }
        f[i] = j;
        i = (i + 1);
    }
    j = 0;
    i = 0;
    while ((i < ((length + count) - 1))) {
        while (((j > 0) && (a.charCodeAt((i % n)) !== b.charCodeAt((j % m))))) {
            j = f[(j - 1)];
        }
        if ((a.charCodeAt((i % n)) === b.charCodeAt((j % m)))) {
            j = (j + 1);
        }
        if ((j === length)) {
            return true;
        }
        i = (i + 1);
    }
    return false;
}
