function findMismatchedSegments(s1, s2) {
    let n = 0;
    let count = 0;
    let i = 0;
    let j = 0;
    let out = [];
    n = s1.length;
    out = Array((2 * n)).fill(0);
    count = 0;
    i = 0;
    while ((i < n)) {
        if ((s1.charCodeAt(i) === s2.charCodeAt(i))) {
            i = (i + 1);
        } else {
            j = (i + 1);
            while (((j < n) && (s1.charCodeAt(j) !== s2.charCodeAt(j)))) {
                j = (j + 1);
            }
            out[(2 * count)] = i;
            out[((2 * count) + 1)] = j;
            count = (count + 1);
            i = j;
        }
    }
    return Array.from({length:count}, (_, iResult) => [s1.slice(out[2*iResult],out[2*iResult+1]),s2.slice(out[2*iResult],out[2*iResult+1])]);
}
