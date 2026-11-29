var minBishopMoves = function(source, target) {
    const dr = source[0] - target[0], dc = source[1] - target[1];
    if ((dr + dc) % 2 != 0) return -1;
        if (Math.abs(dr) === Math.abs(dc)) return 1;
    return 2;
};
