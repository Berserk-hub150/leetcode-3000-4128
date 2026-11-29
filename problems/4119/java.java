class Solution {
    public int minSetBits(int[] nums, int k) {
        int B=17,S=1<<B;
        int[] c=new int[B];
        boolean[] bad=new boolean[S];
        for(int i=0;i<nums.length;i++) {
            int m=0;
            for(int b=0;b<B;b++) {
                c[b]+=(nums[i]>>b)&1;
                if(i>=k) c[b]-=(nums[i-k]>>b)&1;
                if(c[b]==k) m|=1<<b;
            }
            if(i>=k-1) {
                if(m==0) return -1;
                bad[m]=true;
            }
        }
        for(int b=0;b<B;b++)
            for(int m=0;m<S;m++)
                if((m&(1<<b))!=0) bad[m]|=bad[m^(1<<b)];
        int ans=B;
        for(int y=1;y<S;y++)
            if(!bad[(S-1)^y]) ans=Math.min(ans,Integer.bitCount(y));
        return ans;
    }
}
