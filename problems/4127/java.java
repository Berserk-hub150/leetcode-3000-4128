class Solution {
    private int bound(long[] x,long target,int l,int r,boolean upper) {
        while(l<r) {
            int m=(l+r)>>>1;
            if(x[m]<target || (upper && x[m]==target)) l=m+1;
            else r=m;
        }
        return l;
    }
    public long maxRevenue(int[] positions,int[] revenue,int gap,long boost) {
        int n=positions.length;
        Integer[] order=new Integer[n];
        for(int i=0;i<n;i++) order[i]=i;
        Arrays.sort(order,Comparator.comparingInt(i->positions[i]));
        long[] x=new long[n],a=new long[n],pre=new long[n+1],suf=new long[n+1];
        for(int i=0;i<n;i++) { x[i]=positions[order[i]]; a[i]=revenue[order[i]]; }
        for(int i=0;i<n;i++) pre[i+1]=Math.max(pre[i],a[i]+pre[bound(x,x[i]-gap,0,i,true)]);
        for(int i=n-1;i>=0;i--) suf[i]=Math.max(suf[i+1],a[i]+suf[bound(x,x[i]+gap,i+1,n,false)]);
        long ans=pre[n];
        for(int i=0;i<n;i++) {
            int l=bound(x,x[i]-2L*gap,0,i,true),r=bound(x,x[i]+2L*gap,i+1,n,false);
            ans=Math.max(ans,pre[l]+a[i]*boost+suf[r]);
        }
        return ans;
    }
}
