function canRemoveAll(types: number[], colors: number[], groupSize: number[]): boolean {
    let n = 0;
    let top = 0;
    let i = 0;
    let t = 0;
    let c = 0;
    let st: number[] = [];
    let sc: number[] = [];
    let counts: number[] = [];
    n = types.length;
    st = Array(n).fill(0);
    sc = Array(n).fill(0);
    counts = Array(n).fill(0);
    top = 0;
    i = 0;
    while ((i < n)) {
        t = types[i];
        c = colors[i];
        if (((top === 0) || (st[(top - 1)] !== t) || (sc[(top - 1)] !== c))) {
            st[top] = t;
            sc[top] = c;
            counts[top] = 0;
            top = (top + 1);
        }
        counts[(top - 1)] = (counts[(top - 1)] + 1);
        if ((counts[(top - 1)] === groupSize[t])) {
            top = (top - 1);
        }
        i = (i + 1);
    }
    return (top === 0);
}
