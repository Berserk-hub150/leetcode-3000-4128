function maxRevenue(positions: number[], revenue: number[], gap: number, boost: number): number {
    const pairs = positions.map((x,i)=>[x,revenue[i]]).sort((a,b)=>a[0]-b[0]);
    const n=pairs.length, x=pairs.map(p=>p[0]), a=pairs.map(p=>BigInt(p[1]));
    const pre: bigint[]=Array(n+1).fill(0n), suf: bigint[]=Array(n+1).fill(0n);
    const max=(u: bigint,v: bigint)=>u>v?u:v;
    function bound(v: number,l: number,r: number,inclusive: boolean): number {
        while(l<r){const m=l+Math.floor((r-l)/2);if(x[m]<v||(inclusive&&x[m]===v))l=m+1;else r=m;}
        return l;
    }
    for(let i=0;i<n;i++) pre[i+1]=max(pre[i],a[i]+pre[bound(x[i]-gap,0,i,true)]);
    for(let i=n-1;i>=0;i--) suf[i]=max(suf[i+1],a[i]+suf[bound(x[i]+gap,i+1,n,false)]);
    let ans=pre[n];
    for(let i=0;i<n;i++) ans=max(ans,pre[bound(x[i]-2*gap,0,i,true)]+a[i]*BigInt(boost)+suf[bound(x[i]+2*gap,i+1,n,false)]);
    return Number(ans);
}
