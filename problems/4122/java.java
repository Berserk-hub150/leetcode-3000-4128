class Solution {
    public long[] earliestActivationTimes(int n,int[][] edges,int[] requiredSignals) {
        List<List<int[]>> g=new ArrayList<>();
        for(int i=0;i<n;i++) g.add(new ArrayList<>());
        for(int[] e:edges) g.get(e[0]).add(new int[]{e[1],e[2]});
        int[] remaining=requiredSignals.clone();
        long[] ans=new long[n];
        Arrays.fill(ans,-1);
        PriorityQueue<long[]> q=new PriorityQueue<>(Comparator.comparingLong(x->x[0]));
        ans[0]=0;
        for(int[] e:g.get(0)) q.add(new long[]{e[1],e[0]});
        while(!q.isEmpty()) {
            long[] e=q.remove();
            int v=(int)e[1];
            if(ans[v]!=-1 || --remaining[v]!=0) continue;
            ans[v]=e[0];
            for(int[] w:g.get(v)) q.add(new long[]{e[0]+w[1],w[0]});
        }
        return ans;
    }
}
