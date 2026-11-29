function rangeWeightedSum(nums: number[], queries: number[][]): number[] {
    const n = nums.length;
    const a = nums.map(BigInt);
    const plain: bigint[] = Array(n+1).fill(0n), weighted: bigint[] = Array(n+1).fill(0n);
    function add(i: number, d: bigint) {
        const wd = BigInt(i+1)*d;
        for (i++; i<=n; i+=i&-i) { plain[i]+=d; weighted[i]+=wd; }
    }
    function prefix(i: number): [bigint,bigint] {
        let p=0n,w=0n;
        for (;i>0;i-=i&-i) { p+=plain[i]; w+=weighted[i]; }
        return [p,w];
    }
    for (let i=0;i<n;i++) add(i,a[i]);
    const ans: number[]=[];
    for (const [op,l,r] of queries) {
        if (op===1) { const v=BigInt(r); add(l,v-a[l]); a[l]=v; }
        else {
            const [p1,w1]=prefix(l), [p2,w2]=prefix(r+1);
            ans.push(Number(w2-w1-BigInt(l)*(p2-p1)));
        }
    }
    return ans;
}
