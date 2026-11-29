class Solution {
    private long[][] fit(int[] a, boolean reverse) {
        int n=a.length;
        long[][] out=new long[n][2];
        PriorityQueue<Long> q=new PriorityQueue<>(Comparator.reverseOrder());
        long cost=0;
        for(int i=0;i<n;i++) {
            long b=(long)a[reverse?n-1-i:i]-i, x=Math.max(1L,b);
            cost+=x-b;
            q.add(x); q.add(x);
            cost+=q.remove()-x;
            out[i][0]=cost; out[i][1]=q.element()+i;
        }
        return out;
    }
    public int minOperations(int[] nums) {
        int n=nums.length;
        if(n<3) return -1;
        long[][] l=fit(nums,false),r=fit(nums,true);
        long ans=Long.MAX_VALUE;
        for(int i=1;i+1<n;i++) {
            long[] a=l[i-1],b=r[n-i-2];
            ans=Math.min(ans,a[0]+b[0]+Math.max(0L,Math.max(a[1],b[1])+1-nums[i]));
        }
        return (int)ans;
    }
}
