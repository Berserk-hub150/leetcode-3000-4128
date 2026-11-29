class Solution {
    public long minCost(int[] nums) {
        long even=0,odd=1L<<60;
        for(int i=1;i+1<nums.length;i++) {
            long x=nums[i],nextEven=Math.min(even,odd+x);
            odd=Math.min(odd,even+x);
            even=nextEven;
        }
        return (long)nums[0]+nums[nums.length-1]+even;
    }
}
