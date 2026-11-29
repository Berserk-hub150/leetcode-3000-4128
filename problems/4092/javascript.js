var calculateScore = function(a,b) {
    const bits = n => n.toString(2).split('1').length-1;
    const x=bits(a), y=bits(b);
    return x >= y ? x*y : Math.floor(y/x);
};
