var isPalindromic = function(s) {
    for (let i=0; i<s.length; ++i)
        for (let b=0; b<8; ++b)
            if (((s.charCodeAt(i)>>b)&1) !== ((s.charCodeAt(s.length-1-i)>>(7-b))&1)) return false;
    return true;
};
