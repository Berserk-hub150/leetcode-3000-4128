class Solution {
    public int findMirrorException(int[] nums) {
        Set<Long> values=new HashSet<>();
        for(int x:nums) values.add((long)x);
        for(int x:nums) {
            long y=Long.parseLong(new StringBuilder(Integer.toString(x)).reverse().toString());
            if(!values.contains(y)) return x;
        }
        return -1;
    }
}
