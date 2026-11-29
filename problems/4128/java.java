class Solution {
    public long[] rangeWeightedSum(int[] nums,int[][] queries) {
        int n=nums.length;
        long[] s=new long[n+1],w=new long[n+1];
        int[] a=nums.clone();
        List<Long> out=new ArrayList<>();
        for(int i=0;i<n;i++) add(s,w,i,a[i]);
        for(int[] q:queries) {
            int l=q[1],r=q[2];
            if(q[0]==1) { add(s,w,l,(long)r-a[l]); a[l]=r; }
            else out.add(sum(w,r+1)-sum(w,l)-(long)l*(sum(s,r+1)-sum(s,l)));
        }
        long[] ans=new long[out.size()];
        for(int i=0;i<ans.length;i++) ans[i]=out.get(i);
        return ans;
    }
    private void add(long[] s,long[] w,int i,long d) {
        long wd=(i+1L)*d;
        for(i++;i<s.length;i+=i&-i) { s[i]+=d; w[i]+=wd; }
    }
    private long sum(long[] a,int i) {
        long s=0;
        for(;i>0;i-=i&-i) s+=a[i];
        return s;
    }
}
