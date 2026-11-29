function assignUmbrella(rain) {
    let n = 0;
    let a = 0;
    let b = 0;
    let i = 0;
    let out = [];
    n = rain.length;
    out = Array(n).fill(0);
    a = 0;
    b = 0;
    i = 0;
    while ((i < n)) {
        if ((rain[i] === 0)) {
            out[i] = 0;
        } else {
            if (((a <= b) && ((i + 1) < n) && (rain[(i + 1)] === 1))) {
                out[i] = 1;
                a = (a + 1);
            } else {
                out[i] = 2;
                b = (b + 1);
            }
        }
        i = (i + 1);
    }
    return Array.from({length:n}, (_, iResult) => ["None","Alice","Bob"][out[iResult]]);
}
