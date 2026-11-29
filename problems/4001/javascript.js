var aggregateTimeSeries = function(series1, series2) {
    let i = 0, j = 0;
    const result = [];
    while (i < series1.length && j < series2.length) {
        const [a, x] = series1[i], [b, y] = series2[j];
        result.push([Math.min(a, b), x + y]);
        if (a <= b) i++;
        if (b <= a) j++;
    }
    while (i < series1.length) result.push(series1[i++]);
    while (j < series2.length) result.push(series2[j++]);
    return result;
};
