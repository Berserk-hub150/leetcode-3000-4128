import "dart:math";
class Solution {
    int countConsistent(List<int> nums) {
        int n = 0;
        int top = 0;
        int i = 0;
        int ans = 0;
        int x = 0;
        int right = 0;
        List<int> left = [];
        List<int> st = [];
        n = nums.length;
        left = List<int>.filled(n, (-1));
        st = List<int>.filled(n, 0);
        top = 0;
        i = 0;
        while ((i < n)) {
            x = nums[i];
            while (((top > 0) && ((nums[st[(top - 1)]] & x) == x))) {
                top = (top - 1);
            }
            if ((top > 0)) {
                left[i] = st[(top - 1)];
            }
            st[top] = i;
            top = (top + 1);
            i = (i + 1);
        }
        top = 0;
        ans = 0;
        i = (n - 1);
        while ((i >= 0)) {
            x = nums[i];
            while (((top > 0) && (nums[st[(top - 1)]] != x) && ((nums[st[(top - 1)]] & x) == x))) {
                top = (top - 1);
            }
            right = n;
            if ((top > 0)) {
                right = st[(top - 1)];
            }
            ans = (ans + ((i - left[i]) * (right - i)));
            st[top] = i;
            top = (top + 1);
            i = (i - 1);
        }
        return ans;
    }
}
